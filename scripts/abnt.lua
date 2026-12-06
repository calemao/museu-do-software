--[[
Filtro do pandoc para os documentos de entrega (ver scripts/gerar_documentos.py).

Aplica a apresentação da ABNT NBR 14724:2024 aos elementos que o Markdown não tem:

  Figuras    ![Título](img.png){#fig-id fonte="Elaborada pelos autores (2026)."}
             vira "Figura N – Título" acima, a imagem e "Fonte: ..." abaixo.
             Com tipo="Gráfico" (ou outra designação), a numeração é própria: "Gráfico N – Título".
  Quadros    ::: {.quadro #qd-id titulo="Título" fonte="Elaborado pelos autores (2026)."}
  Tabelas    ::: {.tabela #tb-id titulo="Título" fonte="..."}
             com a tabela Markdown dentro; vira "Quadro N – Título" (ou Tabela N) acima e a fonte abaixo.
  Remissões  @fig-id, @qd-id e @tb-id no texto viram "Figura N", "Quadro N" e "Tabela N".

  Marcadores de estrutura (Divs vazias):
    ::: quebra :::                      quebra de página
    ::: {.resumo titulo="Resumo"} ...   título centralizado sem número e parágrafos do resumo
    ::: {.lista tipo="Figura"} :::      lista de ilustrações (campo de índice); também Quadro e Tabela
    ::: sumario :::                     sumário (campo de índice)
    ::: fim-pretextual :::              fim dos elementos pré-textuais (quebra de seção da numeração)
]]

local contadores = { Figura = 0, Quadro = 0, Tabela = 0 }
local rotulos = {}

local TITULOS_LISTA = {
  Figura = "Lista de ilustrações",
  Quadro = "Lista de quadros",
  Tabela = "Lista de tabelas",
}

local function estilo(nome, blocos)
  return pandoc.Div(blocos, pandoc.Attr("", {}, { ["custom-style"] = nome }))
end

local function inline_md(texto)
  local doc = pandoc.read(texto, "markdown")
  if #doc.blocks == 0 then return pandoc.Inlines({}) end
  return doc.blocks[1].content
end

local function legenda(tipo, titulo, estilo_lista)
  contadores[tipo] = (contadores[tipo] or 0) + 1
  local n = tostring(contadores[tipo])
  local ins = pandoc.Inlines({ pandoc.Str(tipo), pandoc.Space(), pandoc.Str(n), pandoc.Space(),
                               pandoc.Str("–"), pandoc.Space() })
  ins:extend(titulo)
  return estilo("Legenda " .. (estilo_lista or tipo), { pandoc.Para(ins) }), n
end

local function fonte(texto)
  if not texto or texto == "" then
    io.stderr:write("aviso: elemento sem fonte\n")
    return nil
  end
  local ins = pandoc.Inlines({ pandoc.Str("Fonte:"), pandoc.Space() })
  ins:extend(inline_md(texto))
  return estilo("Fonte", { pandoc.Para(ins) })
end

local function campo_indice(instrucao, aviso)
  return pandoc.RawBlock("openxml",
    '<w:p><w:r><w:fldChar w:fldCharType="begin" w:dirty="true"/></w:r>' ..
    '<w:r><w:instrText xml:space="preserve"> ' .. instrucao .. ' </w:instrText></w:r>' ..
    '<w:r><w:fldChar w:fldCharType="separate"/></w:r>' ..
    '<w:r><w:t>' .. aviso .. '</w:t></w:r>' ..
    '<w:r><w:fldChar w:fldCharType="end"/></w:r></w:p>')
end

local QUEBRA = pandoc.RawBlock("openxml", '<w:p><w:r><w:br w:type="page"/></w:r></w:p>')

local function titulo_pre(texto)
  return estilo("Titulo Sem Numero", { pandoc.Para({ pandoc.Str(texto) }) })
end

local function figura(fig)
  local img
  fig:walk({ Image = function(i) img = img or i end })
  if not img then return nil end
  local titulo = pandoc.utils.blocks_to_inlines(fig.caption.long)
  local id = fig.identifier ~= "" and fig.identifier or img.identifier
  -- outras ilustrações (Gráfico, Diagrama...) têm numeração própria e entram na lista de ilustrações
  local designacao = img.attributes.tipo or "Figura"
  img.attributes.tipo = nil
  local leg, n = legenda(designacao, titulo, "Figura")
  if id ~= "" then rotulos[id] = designacao .. " " .. n end
  local f = fonte(img.attributes.fonte)
  img.attributes.fonte = nil
  img.identifier = ""
  local saida = { leg, estilo("Figura", { pandoc.Para({ img }) }) }
  if f then table.insert(saida, f) end
  return saida
end

local function bloco(div)
  local c = div.classes
  if c:includes("quebra") then return QUEBRA end
  if c:includes("fim-pretextual") then
    return pandoc.Para({ pandoc.Str("§FIM-PRETEXTUAL§") })
  end
  if c:includes("sumario") then
    return { titulo_pre("Sumário"),
             campo_indice('TOC \\o "1-3" \\h \\z \\u', "Atualize este campo para gerar o sumário."),
             QUEBRA }
  end
  if c:includes("lista") then
    local tipo = div.attributes.tipo or "Figura"
    return { titulo_pre(TITULOS_LISTA[tipo]),
             campo_indice('TOC \\h \\z \\t "Legenda ' .. tipo .. ',4"',
                          "Atualize este campo para gerar a " .. TITULOS_LISTA[tipo]:lower() .. "."),
             QUEBRA }
  end
  if c:includes("resumo") then
    local saida = { titulo_pre(div.attributes.titulo or "Resumo") }
    for _, b in ipairs(div.content) do
      table.insert(saida, estilo("Resumo", { b }))
    end
    table.insert(saida, QUEBRA)
    return saida
  end
  local tipo = c:includes("quadro") and "Quadro" or (c:includes("tabela") and "Tabela" or nil)
  if tipo then
    local leg, n = legenda(tipo, inline_md(div.attributes.titulo or ""))
    if div.identifier ~= "" then rotulos[div.identifier] = tipo .. " " .. n end
    local saida = { leg }
    for _, b in ipairs(div.content) do
      if b.t == "Table" then b.caption.long = pandoc.Blocks({}) end
      table.insert(saida, b)
    end
    local f = fonte(div.attributes.fonte)
    if f then table.insert(saida, f) end
    return saida
  end
  return nil
end

function Pandoc(doc)
  doc = doc:walk({ Figure = figura, Div = bloco })
  doc = doc:walk({
    Cite = function(cite)
      local id = cite.citations[1].id
      if #cite.citations == 1 and rotulos[id] then
        local tipo, n = rotulos[id]:match("^(%S+) (%S+)$")
        return { pandoc.Str(tipo), pandoc.Space(), pandoc.Str(n) }
      end
      if rotulos[id] == nil and (id:match("^fig%-") or id:match("^qd%-") or id:match("^tb%-") or id:match("^gr%-")) then
        io.stderr:write("aviso: remissão sem destino: " .. id .. "\n")
      end
    end,
  })
  return doc
end

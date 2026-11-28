-- Creditos e licenca das imagens dos verbetes, e marcacao das fontes que vem dos textos ampliados.
-- O conteudo (textos e imagens) e carregado pela migracao repetivel R__textos_e_midias.sql,
-- gerada por scripts/gerar_textos.py a partir de conteudo/textos/*.md e conteudo/midias.txt.
ALTER TABLE midia ADD COLUMN credito VARCHAR(300);
ALTER TABLE midia ADD COLUMN licenca VARCHAR(200);
ALTER TABLE midia ADD COLUMN fonte_url VARCHAR(1000);
ALTER TABLE midia ADD COLUMN ordem INTEGER DEFAULT 0 NOT NULL;
-- TRUE = imagem protegida usada provisoriamente no ambiente academico; revisar antes de publicar.
ALTER TABLE midia ADD COLUMN provisoria BOOLEAN DEFAULT FALSE NOT NULL;
ALTER TABLE fonte ADD COLUMN origem VARCHAR(20);

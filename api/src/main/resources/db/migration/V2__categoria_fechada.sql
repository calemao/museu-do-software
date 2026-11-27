-- Lista fechada de categorias de evento (ver docs/modelo-de-dados.md)
ALTER TABLE evento ADD CONSTRAINT ck_evento_categoria CHECK (categoria IN (
    'TEORIA', 'LINGUAGEM', 'FERRAMENTA', 'SISTEMA_OPERACIONAL', 'PLATAFORMA', 'SISTEMA',
    'PRODUTO', 'LEGISLACAO', 'INSTITUICAO', 'HARDWARE'));

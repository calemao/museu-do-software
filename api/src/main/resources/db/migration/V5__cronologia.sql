-- Campos auxiliares da cronologia (necessidade estrutural: intervalos, datas aproximadas e divergencias).
-- Os valores sao carregados pela migracao repetivel R__acervo_e_cronologia.sql, gerada por
-- scripts/gerar_seed.py a partir da aba "Eventos" da planilha. A ordenacao nunca usa data_exibicao.
ALTER TABLE evento ADD COLUMN ano_fim INTEGER;
ALTER TABLE evento ADD COLUMN data_aproximada BOOLEAN DEFAULT FALSE NOT NULL;
ALTER TABLE evento ADD COLUMN nota_data VARCHAR(1000);

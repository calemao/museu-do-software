@@ fontes
Princípios para Infraestruturas do Mercado Financeiro: SPI || Banco Central do Brasil || Documento oficial || || https://www.bcb.gov.br/content/estabilidadefinanceira/sistemapagamentosinstantaneos_docs/principios_infraestruturas_mercado_financeiro.pdf
Circular nº 3.985 (DICT, conta transacional e Conta PI) || Banco Central do Brasil || Norma || 2020 || https://normativos.bcb.gov.br/Lists/Normativos/Attachments/50921/Circ_3985_v3_L.pdf
Banco Central publica regras e avança na implementação do Pix || Teletime || Reportagem || 2020 || https://teletime.com.br/16/06/2020/banco-central-publica-regras-e-avanca-na-implementacao-do-pix/
Pix celebra 6 anos como motor de inclusão e eficiência financeira || Agência Gov || Notícia oficial || 2026 || https://agenciagov.ebc.com.br/noticias/202611/pix-celebra-6-anos-como-motor-de-inclusao-e-eficiencia-financeira-em-todo-o-brasil
Pix bate recorde em 2025 e movimenta R$ 35,4 trilhões || Metrópoles || Reportagem || 2026 || https://metropoles.com/brasil/pix-bate-recorde-em-2025-e-movimenta-r-354-trilhoes
Pix completa 6 anos e supera 1 bilhão de chaves cadastradas || SBT News || Reportagem || 2026 || https://sbtnews.sbt.com.br/noticia/economia/pix-completa-6-anos-e-supera-1-bilhao-de-chaves-cadastradas
@@ texto
## Antes do Pix

Até 2020, transferir dinheiro entre bancos no Brasil dependia de instrumentos como a TED e o DOC, com horários de funcionamento e tarifas, ou do boleto, que podia levar dias para ser compensado. A base técnica para movimentar dinheiro em tempo real entre instituições já existia desde 2002, quando o Banco Central pôs em funcionamento o [Sistema de Transferência de Reservas](/evento/sistema-de-pagamentos-brasileiro-e-o-str), mas ela atendia aos bancos, não diretamente às pessoas. Em 2018, o Banco Central já apresentava, no Relatório de Economia Bancária, o desenho de um sistema de pagamentos instantâneos para o país.

[[imagem 1]]

## Uma infraestrutura pública, não um aplicativo

O Pix não é um aplicativo nem um banco: é uma **infraestrutura** criada e operada pelo **Banco Central do Brasil**. As pessoas usam o Pix pelo aplicativo da sua própria instituição (banco, cooperativa ou instituição de pagamento), e todas essas instituições se conectam a dois sistemas centrais do Banco Central:

- o **DICT** (Diretório de Identificadores de Contas Transacionais), que guarda as **chaves Pix** e as associa às contas;
- o **SPI** (Sistema de Pagamentos Instantâneos), que **liquida** cada pagamento, transferindo o dinheiro entre as instituições.

Em junho de 2020, o Banco Central instituiu oficialmente o SPI e a **Conta Pagamentos Instantâneos (Conta PI)**, uma conta que cada participante direto mantém no próprio BC. O cadastro das chaves começou em 5 de outubro, o sistema entrou em operação restrita em 3 de novembro, e o **funcionamento pleno começou em 16 de novembro de 2020**.

## Como uma transação acontece

Para quem usa, o Pix leva poucos segundos. Por trás, várias etapas de software trocam mensagens entre a instituição de quem paga, o Banco Central e a instituição de quem recebe. Siga o caminho de um pagamento:

[[interativo fluxo-pix]]

Dois detalhes técnicos explicam a confiança no sistema. A liquidação é **bruta e em tempo real** (LBTR): cada pagamento é processado e liquidado individualmente, assim que chega, e não pode ser desfeito pelo sistema. E o SPI funciona **24 horas por dia, 7 dias por semana**, sem janelas de fechamento, numa arquitetura de alta disponibilidade com redundância completa, conectada às instituições pela Rede do Sistema Financeiro Nacional (RSFN).

> **Chave não é conta.** A chave Pix (CPF, CNPJ, e-mail, celular ou uma chave aleatória) é só um apelido. O DICT a traduz nos dados da conta, e por isso o pagador vê o nome do recebedor antes de confirmar.

## Os números de uma adoção rápida

Em 2025, o Pix registrou 79,8 bilhões de transações, que movimentaram R$ 35,36 trilhões. Em 2026, até outubro, já eram 76 bilhões de transações, 17,6% a mais que no mesmo período do ano anterior. Em 6 de novembro de 2026, o sistema bateu o recorde de **319,7 milhões de transações em um único dia**.

Segundo o governo federal, em outubro de 2026 o Pix tinha 154 milhões de usuários pessoas físicas, o equivalente a 89% da população adulta, e 14 milhões de pessoas jurídicas ativas. O Banco Central atribui ao Pix um papel central na inclusão financeira: a parcela de adultos com conta bancária chegou a 96,4%.

> **Atenção às fontes.** Os números do Pix mudam todos os meses e variam conforme o critério (usuários cadastrados ou ativos, por exemplo). Os valores acima são os divulgados em novembro de 2026; o Banco Central publica as estatísticas atualizadas mensalmente.

## Por que o Pix está num museu do software

O Pix mostra como o software se tornou infraestrutura de um país. Não há nele uma grande invenção de hardware: o que existe são sistemas, protocolos e regras que permitem a centenas de instituições diferentes trocar mensagens padronizadas com segurança, a qualquer hora. É também um caso brasileiro que chamou atenção internacional, e que se conecta a outras iniciativas do sistema financeiro, como o [Open Finance](/evento/open-banking-e-open-finance-no-brasil).

## Linha do tempo

:: 2002 | Entra em funcionamento o STR, liquidação em tempo real entre bancos.
:: 2018 | O Banco Central apresenta o desenho do sistema de pagamentos instantâneos.
:: 06/2020 | Instituídos o SPI e a Conta PI.
:: 05/10/2020 | Começa o cadastro das chaves Pix.
:: 16/11/2020 | Funcionamento pleno do Pix.
:: 06/11/2026 | Recorde de 319,7 milhões de transações em um dia.

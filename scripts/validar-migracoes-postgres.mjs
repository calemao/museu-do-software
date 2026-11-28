// Aplica as migrações do Flyway (V1..Vn e depois as repetíveis R__) num PostgreSQL embutido (PGlite),
// confere a contagem do acervo e reaplica as repetíveis para provar que podem rodar de novo.
// Não substitui subir a API com o perfil postgres: valida o SQL, não o mapeamento do JPA.
//
// Uso (na raiz do repositório):
//   npm install --prefix scripts/.pglite @electric-sql/pglite
//   node scripts/validar-migracoes-postgres.mjs
import fs from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';
import { fileURLToPath, pathToFileURL } from 'node:url';

const raiz = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const pasta = path.join(raiz, 'api', 'src', 'main', 'resources', 'db', 'migration');
let PGlite;
try {
  const req = createRequire(path.join(raiz, 'scripts', '.pglite', 'package.json'));
  ({ PGlite } = await import(pathToFileURL(req.resolve('@electric-sql/pglite')).href));
} catch {
  console.error('Instale antes: npm install --prefix scripts/.pglite @electric-sql/pglite');
  process.exit(2);
}

const arquivos = fs.readdirSync(pasta);
const versionadas = arquivos.filter((f) => /^V\d+__.*\.sql$/.test(f))
  .sort((a, b) => parseInt(a.slice(1), 10) - parseInt(b.slice(1), 10));
const repetiveis = arquivos.filter((f) => /^R__.*\.sql$/.test(f)).sort();
const db = new PGlite();
const versao = (await db.query('select version() as v')).rows[0].v;
console.log('Banco:', versao.split(' on ')[0]);

let falhas = 0;
for (const f of [...versionadas, ...repetiveis, ...repetiveis]) {
  try {
    await db.exec(fs.readFileSync(path.join(pasta, f), 'utf8'));
    console.log('  OK     ', f);
  } catch (e) {
    console.log('  FALHOU ', f, '-', e.message);
    falhas++;
    break;
  }
}
if (!falhas) {
  const q = async (sql) => (await db.query(sql)).rows[0];
  const c = {
    periodos: (await q('select count(*)::int n from periodo')).n,
    eventos: (await q('select count(*)::int n from evento')).n,
    comTexto: (await q('select count(*)::int n from evento where texto is not null')).n,
    imagens: (await q('select count(*)::int n from midia')).n,
    provisorias: (await q('select count(*)::int n from midia where provisoria')).n,
    fontes: (await q('select count(*)::int n from fonte')).n,
  };
  console.log('Contagens:', JSON.stringify(c));
  // as restrições de interação também precisam valer no PostgreSQL
  await db.exec("insert into sessao (id, iniciada_em) values ('teste', now())");
  try {
    await db.exec("insert into interacao (sessao_id, tipo_evento, tela, ocorrido_em) values ('teste', 'ABRIR_TELA', 'inicio', now())");
    console.log('  OK      interação válida gravada');
  } catch (e) {
    console.log('  FALHOU  interação válida recusada -', e.message);
    falhas++;
  }
  try {
    await db.exec("insert into interacao (sessao_id, tipo_evento, tela, ocorrido_em) values ('teste', 'INVALIDO', 'x', now())");
    console.log('  FALHOU  restrição de tipo_evento não barrou um valor inválido');
    falhas++;
  } catch {
    console.log('  OK      restrição de tipo_evento barra valores inválidos');
  }
}
console.log(falhas ? `${falhas} falha(s)` : '0 falhas');
process.exit(falhas ? 1 : 0);

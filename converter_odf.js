// ============================================================================
// Arquivo: converter_odf.js
// Titulo: Conversor de Documentacao Markdown para LibreOffice Writer (.odt)
// Tecnologias: Node.js, HTML5, CSS3, LibreOffice Headless (ODF)
// Tema: Light / Dark / Auto
// Autor: Felipe Rodrigues - FullTime Technology
// ============================================================================

const fs = require('fs');
const path = require('path');
const { execFileSync } = require('child_process');

const rootDir = __dirname;
const outDir = path.join(rootDir, 'Docs-ODF');
const tmpDir = path.join(outDir, '_tmp_html');

const candidatosLibreOffice = [
  'C:\\Program Files\\LibreOffice\\program\\soffice.exe',
  'C:\\Program Files (x86)\\LibreOffice\\program\\soffice.exe',
  '/usr/bin/soffice',
  '/usr/bin/libreoffice'
];

const soffice = candidatosLibreOffice.find((p) => fs.existsSync(p)) || 'soffice';

fs.mkdirSync(outDir, { recursive: true });
fs.mkdirSync(tmpDir, { recursive: true });

const arquivos = [
  { src: path.join(rootDir, '01-AMBIENTE-PORTAVEL.md'), nome: '01-AMBIENTE-PORTAVEL' },
  { src: path.join(rootDir, '02-AMBIENTE-IDE-VSCODE.md'), nome: '02-AMBIENTE-IDE-VSCODE' },
  { src: path.join(rootDir, '03-CONFIGURACAO-APIS-GRATUITAS.md'), nome: '03-CONFIGURACAO-APIS-GRATUITAS' },
  { src: path.join(rootDir, '04-PROMPTS-E-REGRAS-PROJETO.md'), nome: '04-PROMPTS-E-REGRAS-PROJETO' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '01-ARQUITETURA-CORE-OOP.md'), nome: '05-ARQUITETURA-CORE-OOP' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '02-BARRAMENTO-DOM-FRONTEND.md'), nome: '06-BARRAMENTO-DOM-FRONTEND' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '03-SEGURANCA-E-PERMISSOES.md'), nome: '07-SEGURANCA-E-PERMISSOES' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '04-ORQUESTRACAO-E-PARAMETRIZACAO.md'), nome: '08-ORQUESTRACAO-E-PARAMETRIZACAO' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '05-STACK-TECNOLOGICA-E-ECOSISTEMA.md'), nome: '09-STACK-TECNOLOGICA-E-ECOSISTEMA' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '06-REANALISE-ARQUITETURAL-E-ENGENHARIA.md'), nome: '10-REANALISE-ARQUITETURAL-E-ENGENHARIA' },
  { src: path.join(rootDir, 'fulltime-core', 'Docs', '07-API-GRAPHQL-MYSQL.md'), nome: '11-API-GRAPHQL-MYSQL' }
];

function escHtml(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

function inlineMd(s) {
  return escHtml(s)
    .replace(/`([^`]+)`/g, '<code>\$1</code>')
    .replace(/\*\*([^*]+)\*\*/g, '<strong>\$1</strong>')
    .replace(/\*([^*]+)\*/g, '<em>\$1</em>');
}

function mdParaHtml(md) {
  const linhas = md.split('\n').map((x) => x.trimEnd());
  let html = '', emCode = false, codeLang = '', codeBuf = [], emLista = false, emTabela = false;
  const fLista = () => { if (emLista) { html += '</ul>\n'; emLista = false; } };
  const fTab = () => { if (emTabela) { html += '</tbody></table>\n'; emTabela = false; } };

  for (const l of linhas) {
    if (l.trim().startsWith('```')) {
      fLista(); fTab();
      if (!emCode) { emCode = true; codeLang = l.trim().slice(3).trim(); codeBuf = []; }
      else {
        emCode = false;
        html += (codeLang ? '<div class="ct">' + escHtml(codeLang.toUpperCase()) + '</div>' : '') + '<pre><code>' + escHtml(codeBuf.join('\n')) + '</code></pre>\n';
      }
      continue;
    }
    if (emCode) { codeBuf.push(l); continue; }
    if (l.trim().startsWith('|') && l.trim().endsWith('|')) {
      fLista();
      const cels = l.trim().slice(1, -1).split('|').map((c) => c.trim());
      if (cels.every((c) => /^[-:]+$/.test(c))) continue;
      if (!emTabela) { emTabela = true; html += '<table><thead><tr>' + cels.map((c) => '<th>' + inlineMd(c) + '</th>').join('') + '</tr></thead><tbody>\n'; }
      else { html += '<tr>' + cels.map((c) => '<td>' + inlineMd(c) + '</td>').join('') + '</tr>\n'; }
      continue;
    } else { fTab(); }
    const hM = l.match(/^(#{1,4})\s+(.+)$/);
    if (hM) { fLista(); html += '<h' + hM[1].length + '>' + inlineMd(hM[2]) + '</h' + hM[1].length + '>\n'; continue; }
    if (/^---+$/.test(l.trim())) { fLista(); html += '<hr/>\n'; continue; }
    const liM = l.match(/^\s*[-*]\s+(.+)$/) || l.match(/^\s*\d+\.\s+(.+)$/);
    if (liM) { if (!emLista) { html += '<ul>\n'; emLista = true; } html += '<li>' + inlineMd(liM[1]) + '</li>\n'; continue; }
    else { fLista(); }
    html += l.trim() === '' ? '<p></p>\n' : '<p>' + inlineMd(l) + '</p>\n';
  }
  fLista(); fTab();
  return html;
}

const css = 'body{font-family:"Liberation Sans",Arial,sans-serif;font-size:11pt;line-height:1.5;color:#1f2937}h1{color:#0f172a;font-size:20pt;border-bottom:2px solid #0284c7;padding-bottom:4pt}h2{color:#0369a1;font-size:15pt}h3{color:#1e293b;font-size:12.5pt}code{font-family:"Liberation Mono",Consolas,monospace;font-size:9.5pt;background:#f1f5f9;padding:1pt 3pt}pre{font-family:"Liberation Mono",Consolas,monospace;font-size:9pt;background:#f8fafc;border:1px solid #cbd5e1;padding:8pt;white-space:pre-wrap}.ct{font-size:8pt;font-weight:bold;color:#475569;margin-top:6pt}table{width:100%;border-collapse:collapse;margin:10pt 0}th{background:#0369a1;color:#fff;text-align:left;padding:6pt;border:1px solid #0284c7}td{padding:5pt 6pt;border:1px solid #cbd5e1}.pb{page-break-before:always}';
const wrap = (t, b) => '<!DOCTYPE html><html lang="pt-BR"><head><meta charset="UTF-8"><title>' + escHtml(t) + '</title><style>' + css + '</style></head><body>' + b + '</body></html>';

let completo = '<h1>Manual Técnico Completo — FullTime Technology</h1><p><strong>Autor:</strong> Felipe Rodrigues | <strong>Licença:</strong> AGPL-3.0-or-later</p><hr/>';

arquivos.forEach((item, idx) => {
  if (!fs.existsSync(item.src)) return;
  const corpo = mdParaHtml(fs.readFileSync(item.src, 'utf8'));
  const htmlFile = path.join(tmpDir, item.nome + '.html');
  fs.writeFileSync(htmlFile, wrap(item.nome, corpo), 'utf8');
  execFileSync(soffice, ['--headless', '--convert-to', 'odt', '--outdir', outDir, htmlFile]);
  console.log('[OK] ' + item.nome + '.odt');
  completo += (idx > 0 ? '<div class="pb"></div>' : '') + corpo;
});

const manHtml = path.join(tmpDir, '00-MANUAL-COMPLETO-FULLTIME.html');
fs.writeFileSync(manHtml, wrap('Manual Completo FullTime', completo), 'utf8');
execFileSync(soffice, ['--headless', '--convert-to', 'odt', '--outdir', outDir, manHtml]);
console.log('[OK] 00-MANUAL-COMPLETO-FULLTIME.odt');
fs.rmSync(tmpDir, { recursive: true, force: true });

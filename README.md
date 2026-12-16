# FullTime Dev Env - Binários Portáteis (GitHub Releases)

**Autor:** Felipe Rodrigues - FullTime Technology (2026)

## Pacotes Publicados nas Releases (`v2026.1`)
- `node-v26.13.1-win-x64.zip`: Runtime Node.js portátil (Windows).
- `mysql-26.10.0-winx64.zip`: Binários MySQL portáteis (sem pasta `data/`).
- `nginx-1.30.8.zip`: Proxy reverso Nginx portátil com `503.html`.
- `VSCodeUserSetup-x64-1.103.2.zip`: Instalador portátil do Visual Studio Code (sem privilégios de administrador).

## Como Baixar ou Publicar
1. **Instalação Automática:** Rodar `.\baixar_binarios.ps1` (ou acionar via `git pull` / `iniciar_ambiente.bat`) para baixar e extrair automaticamente os pacotes ausentes no host.
2. **Nova Release:** Rodar `.\empacotar_releases.ps1` para gerar os `.zip` em `dist/` e anexá-los em **Lançamentos** no GitHub.

## Documentação Centralizada no Hub (fulltime-core)

Os documentos de arquitetura, segurança, operação e manuais compartilhados estão centralizados no repositório núcleo (**Hub**):

- [01 — Arquitetura Core OOP e Hub-and-Spoke](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/01-ARQUITETURA-CORE-OOP.md)
- [02 — Barramento Central de Eventos DOM (FTDomBus)](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/02-BARRAMENTO-DOM-FRONTEND.md)
- [03 — Segurança, Controle de Acesso (RBAC) e Retaguarda](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/03-SEGURANCA-E-PERMISSOES.md)
- [04 — Orquestração de Ambiente e Isolamento de PIDs](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/04-ORQUESTRACAO-E-PARAMETRIZACAO.md)
- [06 — Reanálise Arquitetural e Modelo OSI](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/06-REANALISE-ARQUITETURAL-E-ENGENHARIA.md)
- [07 — API GraphQL Centralizada](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/07-API-GRAPHQL-MYSQL.md)
- [12 — Catálogo de Scripts Autômatos](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/12-CATALOGO-SCRIPTS-AUTOMATOS.md)
- [13 — Manual Completo de Instalação](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/13-MANUAL-INSTALACAO.md)
- [14 — Manual de Implementação e Desenvolvimento](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/14-MANUAL-IMPLEMENTACAO-E-DESENVOLVIMENTO.md)
- [15 — Desempenho, Eficiência e Otimização](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/15-DESEMPENHO-E-OTIMIZACAO.md)
- [Guia Node.js e Android Termux](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/guia-nodejs-android-termux.md) | [DNS](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/DNS.md) | [Hosts Remotos](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/MANUAL-HOSTS-REMOTOS.md) | [Skills e MCPs](https://github.com/feliper272812/ffulltime-core/blob/main/Docs/MANUAL-SKILLS-MCPS.md)
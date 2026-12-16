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
# FullTime Dev Env - Binários Portáteis (GitHub Releases)

**Autor:** Felipe Rodrigues - FullTime Technology (2026)

## Pacotes Publicados nas Releases
- `nodejs-win-x64.zip`: Runtime Node.js portátil (Windows).
- `mysql-win-x64.zip`: Binários MySQL portáteis (sem pasta `data/`).
- `nginx-win-x64.zip`: Proxy reverso Nginx portátil com `503.html`.

## Como Gerar e Publicar
1. Rodar `.\empacotar_releases.ps1` para gerar os `.zip` limpos em `dist/`.
2. Anexar os arquivos de `dist/` em uma nova Release (ex.: `v2026.1`) no GitHub.
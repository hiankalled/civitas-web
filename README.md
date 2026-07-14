# Civitas Tech — Site

Site estático de apresentação dos produtos Civitas Tech.

## Desenvolvimento local

Abra `index.html` no navegador, ou use Docker:

```bash
docker compose up --build
```

Acesse http://localhost:8080

## Deploy no EasyPanel

1. Crie um **App** → **App** (Docker) no EasyPanel.
2. Em **Source**, conecte este repositório GitHub (ou use o Dockerfile do repo).
3. Configure:
   - **Dockerfile path:** `Dockerfile`
   - **Port:** `80`
4. Domínio: aponte o domínio do app na aba Domains (proxy SSL automático).
5. Deploy.

Não é necessário definir variáveis de ambiente — o site é 100% estático (nginx).

### Teste rápido local

```bash
docker build -t civitas-web .
docker run --rm -p 8080:80 civitas-web
```

## Páginas

| Arquivo | Conteúdo |
|---------|----------|
| `index.html` | Landing Civitas Tech |
| `legistrack.html` | Gestão de câmaras |
| `coleta-inteligente.html` | Coleta urbana |
| `cidadereporta.html` | Zeladoria urbana |
| `rede-acolhe.html` | Proteção à mulher |
| `edutrack.html` | Educação municipal |
| `saudetrack.html` | Saúde pública |

Telas dos apps são ilustrativas, com dados fictícios.

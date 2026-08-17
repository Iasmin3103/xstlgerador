## Deploy recomendado (Render.com grátis + Docker + OpenSCAD)

### 1) Pré-requisitos (no seu PC)
- Node já está ok.
- Tenha Docker instalado (para testar localmente).
- Tenha uma conta no Render (login com GitHub).

### 2) Teste local com Docker (antes de subir)
Na raiz do projeto:

```powershell
docker build -t xstlgerador .
docker run --rm -p 8080:8080 xstlgerador
```

Abra:
- `http://localhost:8080`
- `http://localhost:8080/health`

### 3) Subir no Render (grátis)
1) Suba o projeto no GitHub (repositório público ou privado).

2) No Render:
- `New +` → **Web Service**
- **Build and deploy from a Git repository**
- Selecione o repo

3) Configurações:
- **Runtime**: Docker
- **Plan**: Free
- **Auto-Deploy**: On
- **Health Check Path**: `/health`

4) Clique em **Create Web Service**.

O Render vai buildar o Dockerfile e publicar. Ao final ele te dá uma URL do tipo:
- `https://<nome>.onrender.com`

### 4) Domínio (opcional)
No Render, abra o serviço → **Settings** → **Custom Domains** e siga as instruções de DNS.

### Observações importantes
- O OpenSCAD roda no servidor: isso consome CPU. No começo, ok. Quando crescer, a evolução é colocar fila (jobs) e cache.
- Google Fonts: o OpenSCAD só usa fontes instaladas no sistema do servidor. Para fontes “custom”, o próximo passo é embutir as TTF/OTF no container (pasta `fonts/`) e configurar o fontconfig.


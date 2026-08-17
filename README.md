# xstlgerador

Gerador de modelos 3D personalizados (arquivos STL) via OpenSCAD, para impressão 3D.

## Funcionalidades

- Geração de chaveiro com texto em relevo
- Geração de coração personalizado (dia das mães)
- Geração de letra decorativa com nome na base
- Preview 3D e download do arquivo STL

## Tecnologias

- Node.js + Express
- OpenSCAD (geração dos modelos 3D)
- Docker

## Como rodar o projeto

```bash
npm install
cp .env.example .env
npm start
```

O servidor sobe em `http://localhost:3000`.

Requer o [OpenSCAD](https://openscad.org/) instalado no sistema (ou use o `Dockerfile` incluso).

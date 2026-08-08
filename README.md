# Full Cycle Rocks!! - Go + Docker

Aplicação em Go, empacotada em uma imagem Docker mínima (build multi-stage com base `scratch`), que imprime:

```
Full Cycle Rocks!!
```

## Imagem no Docker Hub

🔗 https://hub.docker.com/r/davidribeirodev/fullcycle-rocks

## Como rodar

```bash
docker run davidribeirodev/fullcycle-rocks
```

## Build local (opcional)

```bash
docker build -t davidribeirodev/fullcycle-rocks .
docker run davidribeirodev/fullcycle-rocks
```

## Como o tamanho foi reduzido

- Build multi-stage: a etapa de compilação usa `golang:1.23-alpine` apenas para gerar o binário; ela não vai para a imagem final.
- Binário compilado estaticamente (`CGO_ENABLED=0`), sem símbolos de debug (`-ldflags="-s -w"`) e sem caminhos absolutos (`-trimpath`).
- Imagem final baseada em `scratch` (0 bytes), contendo apenas o binário compilado (~1,3 MB).

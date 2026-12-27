# rulpalacios-site

Sitio personal de Raúl Palacios, hecho con Rails y Tailwind CSS.

## Desarrollo

Necesitas Ruby 3.2.2, Node 20 o posterior, Yarn y PostgreSQL.

```bash
bundle install
yarn install
yarn build && yarn build:css
bin/rails db:prepare
bin/dev
```

Pruebas: `bin/rails test`

## Agregar un post

Crea `content/posts/<slug>.md`. El nombre del archivo es la URL: `/posts/<slug>`.

```markdown
---
title: "Título del post"
date: 2027-01-15
description: "Una frase para buscadores y redes."
draft: true
video: # opcional
  id: "gCQXn_6K5Jo"
  title: "Título del video"
  duration: "2:33"
---

Texto en Markdown.
```

Con `draft: true` el post solo se ve en desarrollo. Para publicarlo, borra esa línea y despliega el sitio. Si no hay posts publicados, la lista y el enlace "Posts" no aparecen.

## Agregar un video

Agrega una línea a `config/videos.yml`, en el lugar donde quieras que aparezca:

```yaml
- { id: "ID_DE_YOUTUBE", title: "Título", duration: "12:48" }
```

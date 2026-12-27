---
title: "Qué es una Agent Skill y cuándo conviene crear una"
date: 2026-12-27
description: "Qué es una Agent Skill, cómo se ve por dentro y en qué casos vale la pena crear una."
draft: true
video:
  id: "gCQXn_6K5Jo"
  title: "Agent Skills: Introducción"
  duration: "2:33"
---

Una Agent Skill es una carpeta con instrucciones que un agente abre solo cuando las necesita. Su archivo principal se llama `SKILL.md`. La carpeta también puede incluir scripts y documentos de referencia.

El agente conoce de entrada el nombre y la descripción de cada skill. Cuando una tarea coincide con esa descripción, lee el resto.

## Cómo se ve por dentro

Este es un `SKILL.md` corto para revisar migraciones de base de datos:

```markdown
---
name: revisar-migraciones
description: Revisa migraciones de base de datos antes de hacer merge. Úsala cuando un cambio agregue o modifique una migración.
---

1. Lee la migración y resume qué tablas y columnas cambia.
2. Comprueba que se pueda revertir y que no bloquee tablas grandes.
3. Reporta los riesgos que encontraste y propón cómo corregirlos.
```

La descripción importa mucho: con ella el agente decide si abre la skill. Por eso dice qué hace y cuándo usarla.

## Cuándo conviene crear una

Conviene cuando repites las mismas instrucciones en varias conversaciones, cuando una tarea tiene pasos que siempre deben seguirse o cuando el agente necesita conocer algo propio de tu proyecto.

Si la instrucción sirve para una sola tarea, basta con escribirla en el mensaje. Si aplica a todo lo que hace el agente, va mejor en las instrucciones generales del proyecto.

[TU EJEMPLO: una skill que uses y qué te resolvió]

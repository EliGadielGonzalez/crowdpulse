# Entrega al hackathon de Supabase — investigación y checklist

## Investigación: qué ha ganado antes
| Proyecto | Edición / categoría | Qué hacía | Lección para Crowdpulse |
|---|---|---|---|
| Whisker Jam | LW12 · Best Overall | Banda de gatos en la TV, se juega desde el teléfono | Teléfono → pantalla compartida = demo memorable ✅ |
| Wordbuzz | LWX · Most Fun (2.º) | Juego de palabras con Realtime | Realtime bien usado puntúa ✅ |
| SupaClicker | LW15 · Most Fun | Clicker con competencia mundial | Interacción masiva en vivo ✅ |
| Minecraft Laser Game | LW12 · Most Fun | Estadísticas en tiempo real | Métricas en vivo ✅ (medidor de energía) |
| Supafork | LWX · Best Overall | Clonar proyectos Supabase en 1 clic | Las herramientas para devs ganan "Overall" |
| Aryn | LW15 · Best AI | Canvas con IA, pgvector + Edge Functions | IA concreta con embeddings (en nuestra hoja de ruta) |
| SupExplain | LW12 · Best AI | IA que explica planes de consulta | IA estrecha y útil > chatbot genérico |
| Figma AI Tickets | LW15 · Best Overall | Plugin Figma → historias de usuario | Resolver un dolor real y claro |

**Criterios de los jueces:** creatividad, que funcione sin fallos, atractivo visual, impresión técnica, uso de Supabase, diversión.
**Categorías:** Best overall · Best use of AI · Most fun · Most technically impressive · Most visually pleasing.

Fuentes: supabase.com/blog/lw15-hackathon · /lw15-hackathon-winners · /lw12-hackathon-winners · /launch-week-x-hackathon-winners · /tags/hackathon

## Checklist de requisitos
- [x] Usa Supabase: Realtime Broadcast, Realtime Presence, Postgres, RLS
- [x] Open source con licencia MIT y repo público
- [x] Equipo de 1 a 4 personas, una sola entrega
- [x] Código hecho durante el evento (librerías externas permitidas)
- [x] Demo pública: https://eligadielgonzalez.github.io/crowdpulse/
- [ ] **Proyecto Supabase LIVE:** crearlo y correr `supabase/schema.sql` (2 min)
- [ ] **Video de unos 1 min** (guion abajo); súbelo a YouTube o Loom
- [ ] **Enviar el formulario oficial** del hackathon vigente (supabase.com/blog/tags/hackathon) antes de la fecha límite

## Guion del video (60 s)
1. **(0–10 s)** "Crowdpulse: el pulso de tu audiencia, en vivo." Pantalla del presentador.
2. **(10–30 s)** Escaneas el QR con el teléfono y tocas 🔥 y 🚀; los emojis flotan en la pantalla grande. El contador de conectados sube.
3. **(30–45 s)** Lanzas una encuesta, votas desde el teléfono y las barras se mueven. Envías una pregunta y le das ▲.
4. **(45–60 s)** "Cómo usa Supabase": Broadcast para reacciones, Presence para conectados, Postgres + RLS con un voto por persona garantizado por la base.

## Textos para el formulario
- **Nombre:** Crowdpulse
- **Descripción corta:** Salas en vivo para demos y pitches: el público escanea un QR y reacciona, vota y pregunta en tiempo real.
- **Cómo usa Supabase:** Realtime Broadcast (reacciones), Realtime Presence (conectados), Postgres (encuestas, votos, preguntas) con claves primarias compuestas para un voto por persona, y RLS que solo permite leer e insertar.
- **Categorías sugeridas:** Most fun · Most visually pleasing · Best overall

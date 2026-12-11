# Crowdpulse ⚡ — el pulso de tu audiencia, en vivo

**Salas en vivo para demos, pitches y clases.** Tu público escanea un QR (sin instalar nada) y **reacciona, vota y pregunta en tiempo real**; el presentador ve la energía de la sala segundo a segundo.

**Demo en vivo:** https://eligadielgonzalez.github.io/crowdpulse/  
Corre en modo **LIVE** contra un proyecto Supabase real (Realtime + Postgres + RLS): abre la sala en la pantalla y entra desde el teléfono con el QR.

## Cómo usa Supabase
| Función | Supabase | Por qué |
|---|---|---|
| Reacciones con emojis flotantes | **Realtime Broadcast** | Latencia baja, sin escribir en BD por cada toque |
| Contador de conectados | **Realtime Presence** | Personas reales en la sala, en vivo |
| Encuestas y votos | **Postgres** + PK `(poll_id, voter)` | 1 voto por persona garantizado por la base |
| Preguntas con ▲ | **Postgres** + PK `(question_id, voter)` | Ranking justo, sin votos duplicados |
| Seguridad | **Row Level Security** | Anónimos solo leen/insertan; nadie edita ni borra |

## Arranque en 2 minutos
1. Crea un proyecto en [supabase.com](https://supabase.com).
2. SQL Editor → pega [`supabase/schema.sql`](supabase/schema.sql) → Run.
3. Abre `https://eligadielgonzalez.github.io/crowdpulse/?url=TU_SUPABASE_URL&key=TU_ANON_KEY`
   (o define `window.CROWDPULSE_URL` / `window.CROWDPULSE_KEY` en `index.html`).
4. **Crear sala** → comparte el QR → el link del QR ya incluye la conexión.

Local: `python3 -m http.server` en esta carpeta y abre `http://localhost:8000`.

## Investigación y entrega
Ver [HACKATHON.md](HACKATHON.md): ganadores anteriores, criterios, checklist y guion del video.

## Por qué gana
- **Demo de 30 s irresistible:** los jueces escanean el QR y sus reacciones aparecen en la pantalla del pitch.
- **Usa 3 piezas de Supabase de verdad** (Broadcast, Presence, Postgres+RLS), cada una donde tiene sentido.
- **Cero fricción:** un solo `index.html`, sin build ni dependencias que instalar; mobile-first.
- **Integridad de datos en la BD**, no en el cliente (llaves primarias compuestas + RLS solo insert/select).
- **Open source (MIT).**

## Hoja de ruta
Auth de presentador (Supabase Auth) para cerrar encuestas · moderación de preguntas · exportar resultados (CSV) · nube de palabras con Edge Functions.

## Licencia
MIT

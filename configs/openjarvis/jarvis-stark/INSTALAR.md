# Kit JARVIS estilo Stark (Windows)

Convierte tu OpenJarvis en un JARVIS con personalidad de mayordomo británico:
te llama "señor", tiene humor seco, habla en español y responde con voz.

| Archivo | Qué hace |
|---|---|
| `config.toml` | Modelo (`qwen3.5:4b`, para gráfica integrada), voz en español y la identidad "JARVIS" |
| `SOUL.md` | La personalidad completa |
| `USER.md` | Tus datos: nombre, cómo te llama, ciudad, trabajo. **Rellénalo tú.** |
| `instalar.ps1` | Copia todo a `%USERPROFILE%\.openjarvis` y respalda lo que ya tenías |

## Instalación

1. Abre **PowerShell** y pega:

   ```powershell
   irm https://raw.githubusercontent.com/marrio90-source/OpenJarvis/claude/zen-ride-9oxs0i/configs/openjarvis/jarvis-stark/instalar.ps1 | iex
   ```

2. Edita tus datos:

   ```powershell
   notepad $env:USERPROFILE\.openjarvis\USER.md
   ```

3. Cierra y vuelve a abrir la app de escritorio de OpenJarvis, o en PowerShell:

   ```powershell
   jarvis chat
   ```

   Prueba: *"¿Quién eres?"* Debería responder como JARVIS y llamarte "señor".

## Hablarle con la voz

```powershell
jarvis chat --voice
```

- La voz en español es `em_alex` (Kokoro, local y gratis). Kokoro necesita
  **eSpeak NG** para idiomas que no son inglés: descárgalo de
  <https://github.com/espeak-ng/espeak-ng/releases> (archivo `.msi`).
- ¿Prefieres el mayordomo británico de las películas, en inglés? En
  `config.toml` cambia `voice_id = "em_alex"` por `voice_id = "bm_george"`.

## Ajustes según tu PC (Ryzen 7 con gráfica integrada)

- Si responde lento, deja `qwen3.5:4b`. Si tienes 16 GB de RAM o más y quieres
  que sea más listo, prueba `qwen3.5:9b` (`ollama pull qwen3.5:9b`).
- Si no te entiende bien al hablar, cambia `model = "base"` por `"small"` en
  `[speech]`.
- Pon tu zona horaria en `[system_prompt] timezone` (por ejemplo
  `"America/Mexico_City"`, `"America/Bogota"` o `"Europe/Madrid"`).

## Volver atrás

El instalador guarda tus archivos anteriores en
`%USERPROFILE%\.openjarvis\respaldo-<fecha>\`. Cópialos de vuelta y listo.

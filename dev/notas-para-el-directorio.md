Texto para el campo «Maintainer notes» del formulario de envío al directorio de
plugins de Omarchy. Se pega tal cual. No forma parte del plugin.

Si aún no lo has arrancado dentro de Omarchy, añade al final:

    Tested in Quickshell directly (loads clean, renders) and validated with
    `omarchy plugin validate`, but not yet smoke-tested inside a real Omarchy
    install.

---

**Dependencies**

Required: `python3`, `ffmpeg`/`ffprobe`, `grim`, `slurp`, `wl-clipboard`.
Recommended: `gpu-screen-recorder` (falls back to `wf-recorder`), `zenity`
(file pickers), `imagemagick` (arrow/shape overlays), `libnotify`.
Optional: `whisper-cpp` for transcription and burnt-in subtitles.

Everything degrades instead of breaking: without a recorder you can still edit,
without whisper the transcript panel tells you how to install it.

**Permissions**

Unsandboxed, like every shell plugin. It shells out only to the binaries above,
plus `sh`, `mkdir`, `rm`, `mv`, `pactl`, `xdg-open` and `notify-send`. Every
call site is in `Estado/` and `tools/` — nothing is generated or eval'd.

**No network access.** The one URL in the source is a *string the UI displays*
telling you how to install a whisper model yourself (`tools/transcribir.py`,
`COMO`). It is never executed and the plugin downloads nothing.

**Disk**

Two places only: recordings and renders next to your videos, and
`~/.local/state/omarchy/omascreen/ajustes.json` for the 13 settings.
Projects are a `.k4v` JSON beside the video plus a `<video>.k4/` folder for
generated assets (graph, SRT, voice-over takes).

**Shape**

One `overlay` entry point. `keepLoaded: true` is deliberate and not cosmetic:
recording runs for minutes with the overlay hidden, so the state has to outlive
the surface.

**Validation**

`omarchy plugin validate` passes on a fresh clone of the published repo. The
render engine ships with its own suite — `python3 tools/prueba_editar.py`, 141
tests. There is a harness to run the plugin outside Omarchy: `dev/probar.sh`.

**Notes**

The source is Spanish (it is a port of the editor in
[k4](https://github.com/k4ditano/k4)); the UI is translated at runtime, English
by default, Russian available, and untranslated strings fall back to Spanish
rather than breaking.

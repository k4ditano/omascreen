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

**No network access** — but this needs a correction, because the first version
of this note claimed it and the claim was not true.

The plugin itself never opens a socket, and the one URL in the source is a
*string the UI displays* telling you how to install a whisper model yourself
(`tools/transcribir.py`, `COMO`). That part was right. What was wrong is that
the claim covered only *our* code: a `.k4v` project is JSON with file paths
inside, and it travels — someone sends you one the way they send you a video.
Nothing stopped one of those paths from being `http://…`, and opening the
project handed it to ffmpeg, which fetched it. Reported by the directory review
and confirmed here against a local server, which logged the `GET` with
libavformat's user-agent.

It is closed now, and by ffmpeg itself rather than by a check that someone
forgets on the seventeenth call site: every `ffmpeg`/`ffprobe` invocation carries
`-protocol_whitelist file,crypto,data`, so a non-file protocol dies as
"Protocol 'http' not on whitelist" without a packet leaving. Loading a project
also rejects any non-local path up front and says so (`revisar_rutas`), the
overlay re-checks before adopting one as the video (`esRutaLocal`), and probes
carry a 20 s timeout. `tools/prueba_rutas.py` fails the build if a new call site
skips any of it.

The same report found a second one, also fixed: an audio layer's `id` went raw
into the filename of the preview copy, so `../` in a crafted project's id put
that file outside the project folder. The id is now sanitised to
`[A-Za-z0-9_-]` before it becomes a name (`nombreSeguro`), and the script
refuses to write outside the folder it is given (`--dentro`) *before* creating
any directory.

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

Two more suites exist because of review findings, and both are written to fail
on the *next* occurrence rather than on the one that was reported:

- `tools/prueba_rutas.py` — no `ffmpeg`/`ffprobe` call without the protocol
  whitelist, no probe without a timeout, no raw id in a filename, no plan
  adopted without a local-path check.
- `tools/prueba_texto.py` — no `Text`/`TextEdit` showing user content without
  `Text.PlainText`, so a caption or a filename can never be read as markup.

Each was checked by reintroducing the defect it covers and confirming it fails.

**Notes**

The source is Spanish (it is a port of the editor in
[k4](https://github.com/k4ditano/k4)); the UI is translated at runtime, English
by default, Russian available, and untranslated strings fall back to Spanish
rather than breaking.

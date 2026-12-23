<h1 align="center"><img alt="SkywardRecomp" src="docs/media/logo.svg" height="56"></h1>

Static recompilation of *The Legend of Zelda: Skyward Sword HD* (Switch, v1.0.0 and v1.0.1) into a native
app with a Vulkan renderer (Metal on macOS). Derived from [LAS Recomp](https://github.com/peiikai/LASRecomp).

<a href="https://recomplauncher.com/game/skywardrecomp"><picture><source media="(prefers-color-scheme: dark)" srcset="https://recomplauncher.com/assets/press/launcher/badge-light.svg"><img alt="Get it on RecompLauncher" src="https://recomplauncher.com/assets/press/launcher/badge-dark.svg" height="48"></picture></a>

<a href="https://ko-fi.com/ramaas8"><img alt="Support on Ko-fi" src="https://ko-fi.com/img/githubbutton_sm.svg" height="32"></a>
<a href="https://github.com/sponsors/Ramasanjaya22"><img alt="Sponsor on GitHub" src="https://img.shields.io/badge/Sponsor-GitHub-EA4AAA?logo=githubsponsors&logoColor=white&style=for-the-badge" height="32"></a>
<a href="https://recompedia.com"><img alt="Listed on Recompedia" src="https://img.shields.io/badge/Listed_on-Recompedia-1F6FEB?style=for-the-badge" height="32"></a>

> **Unofficial fan project, not affiliated with or endorsed by Nintendo.** "The Legend of Zelda" and "Skyward Sword"
> are trademarks of Nintendo. This repository contains **no** game code, assets, fonts, keys or game files.
> You must supply your own legally obtained copy of the game; the build generates C code locally from your files,
> and that output (`generated/`, `extracted/`, `input/`) is git-ignored and must never be shared.

## Highlights

- **Henriko Magnifico's 4K texture pack** is supported: install the zip you downloaded from the **Textures** page and the
  game's textures are replaced with the 4K ones (Vulkan renderer; see Texture packs below).
- His **ReShade presets** run on the game picture, and **NVIDIA DLSS / DLAA** and **AMD FSR 3.1 / 4** are built in.
- **Keyboard + mouse**, a **mods manager** (including Linkle of the Sky), 21:9 ultrawide and 30 to 120 fps.

## How to play

You need your own *Skyward Sword HD* **1.0.0 base game** (`01002DA013484000`, `v0`, no update): its `.nsp` or `.xci`
with your Switch's `prod.keys`, a decrypted `.dnsp` or `.dxci` or a [`.nup`](https://github.com/a55uka/nup) (no keys needed),
or a folder with its `exefs` and `romfs`.

- **RecompLauncher:** install SkywardRecomp there and pick your copy (and `prod.keys` for a `.nsp`/`.xci`). It builds the
  game code once and keeps it up to date; its setup is in [`recomplauncher.json`](recomplauncher.json).
- **By hand:** download the Windows zip from [Releases](https://github.com/Ramasanjaya22/SkywardRecomp/releases),
  unzip it somewhere you can write to, run `skywardrecomp.exe` and choose your copy (and `prod.keys` for a `.nsp`/`.xci`)
  on the start screen.
- **Scripts:** `skywardrecomp --prepare --game=<folder or .nsp/.xci/.nup/.dnsp/.dxci> --keys=<prod.keys>` sets it up without a window
- **CPU baseline:** the recompiled game code targets AVX2 (x86-64-v3) by default; on an AVX-only CPU
  (Sandy Bridge / 2011 or newer) build with `make GAME_ISA=v2`. Compatibility mode: the FP SIMD helpers
  then fall back to separate multiply/add (no FMA), so fused floating-point results can differ by one
  rounding from a v3 build; measured intro performance was unchanged.
  (`progress <0..1> <step>` lines on stdout), then `skywardrecomp --play` starts the game.
- **Unpacked RomFS folder:** `skywardrecomp --play --romfs=<folder>` reads the game's `romfs/` folder in place (with the
  game code already set up in the data folder), the same layout a folder setup uses.

## Demo

[![Watch the demo on YouTube](docs/media/thumbnail.jpg)](https://youtu.be/9IO_0E08EZA)

▶ [Watch the 1-minute demo on YouTube](https://youtu.be/9IO_0E08EZA)

## Screenshots

Running natively on Windows (Vulkan, 21:9 ultrawide).

| | |
|---|---|
| ![Skyloft field](docs/media/screenshot-1.png) | ![Skyloft bell](docs/media/screenshot-2.png) |
| ![Fighting a Deku Baba in Faron Woods](docs/media/shot-baba-fight.jpg) | ![Faron Woods meadow](docs/media/shot-pouch-meadow.jpg) |
| ![In-game Visuals menu with ReShade presets](docs/media/shot-reshade-presets.jpg) | ![In-game Mods browser](docs/media/shot-mods-browser.jpg) |

## Mods

Texture and model mods load in game. Nothing below is shipped here; each is its author's work, and you get it from their
page.

- **[Henriko Magnifico](https://www.henrikomagnifico.com/zelda-skyward-sword-4k):** the 4K texture pack and the ReShade
  presets (see Texture packs below).
- **[Linkle of the Sky](https://gamebanana.com/mods/646616)** by Natalie_Inkwell: Linkle's model in place of Link's. The
  Mods page installs it in one click.

### Mods with game code (experimental)

A mod whose folder holds `exefs/main` (the game's own code, patched, as randomizers make) can be installed too. The Mods
list marks it "Game code mod". Switching one on or off makes the game code build again once, as the start screen says,
because the code is built on your PC from that file. Only one such mod can be on at a time, its `main` must be for the
game version you have. It may carry a patched `main` and `sdk` and one module of its own (`subsdk8` and the like, placed in
memory where the patched `main` expects it). A mod that replaces `rtld`, `subsdk0` or `subsdk1` is refused. Install it with
**From Folder** on the Mods page.

Two examples:

| | |
|---|---|
| ![Character model mod](docs/media/mod-2b.png) | ![Character model mod](docs/media/mod-cj.png) |

## Progress

**Overall: 100%**

```
[████████████████████] 100%
```

Boot to the title screen, audio, the Vulkan and Metal renderers, frame pacing, ultrawide, keyboard + mouse, mods, texture
packs, ReShade presets and the launcher are done. CI builds and tests Windows, Linux and macOS.

## Setup

Start here: [docs/SETUP.md](docs/SETUP.md) (requirements, game files, prod.keys, troubleshooting).

See [Saving and transferring data](docs/saves.md) for backups and emulator save transfers.

## Settings menu

F1 opens it in the game; the start screen has the same pages, except Cheats. A greyed row says what it needs, for example "Needs Mouse combat". A **Restart** tag marks a setting that applies on the next launch. **Reset this page** at the bottom of Video, Audio, Controls and Cheats puts that page back to its defaults after a second press; window state (Fullscreen, monitor, aspect), key bindings and your stick and gyro calibration stay. **Cheats** turns on the optional cheats; each row says what it does.

**NVIDIA DLSS / DLAA** and **AMD FSR 3.1 / 4** (Video → upscaler) are **not bundled**. Press **Install** under the switch
(start screen Settings or the in-game menu, x86-64 Windows and Linux): the files come from NVIDIA's and AMD's own GitHub,
are checked against fixed checksums and go into your data folder, under their makers' licenses.

- **DLSS / DLAA** needs an NVIDIA RTX GPU. **Install DLSS / DLAA** (about 65 MB, also Frame Generation) shows on an NVIDIA
  card without the files; restart afterwards. On other GPUs the switch is greyed out and no install is offered.
- **FSR 3.1 / 4** works on any GPU. On Windows **Install FSR 3.1 / 4** (about 35 MB) gets AMD's signed DLLs; on Linux
  x86_64 **Install FSR 4** gets a native build of FSR 4 (about 70 MB, checked against the release's SHA256SUMS). No restart.

You can also put `nvngx_dlss*.dll` / `libnvidia-ngx-dlss*.so.*` beside the exe or in the data folder yourself, and
`amd_fidelityfx_loader_vk.dll` + `amd_fidelityfx_upscaler_vk.dll` beside the exe or in `<data folder>/fsr/`.

**Upgrading from 0.9.0:** the first start looks for the DLSS and FSR files you already have and uses them: in the folder you
updated, in the old SkywardRecomp folder next to the new one or in Downloads (Windows), and inside the 0.9.0 AppImage if it
is still in the same folder, Downloads or Applications (Linux, DLSS). The in-app update replaces the AppImage, so after it
on Linux press **Install DLSS / DLAA** once. Files found outside
the program's own folder are used only when they are exactly NVIDIA's and AMD's (SHA-256). FSR 4 installed on Linux stays
installed.

**It is on by default** where it can run: with the Upscaler left on its default (Reset this page puts it back), a card with 8 GB or more of video memory that runs DLSS (RTX) or FSR (any GPU with the runtime above) uses it, DLSS first; the FSR row is then FSR in its Native AA mode. Pick any other upscaler (or switch the engine off) and your choice stays. Cards with less memory, and integrated GPUs, keep the plain upscaler.

## Keyboard + mouse

Free camera look is **off by default** (nothing in game turns it on; a controller only turns the camera with L held). Controls tab → **Keyboard and mouse** → **Keyboard + Mouse preset** applies the preset and turns on Mouse camera, Mouse combat and Free camera look (the mouse camera needs Free camera). Mouse sensitivity appears under them; with Mouse combat on, so do slash deadzone, diagonal snap and the RMB shield bash toggle. **Keyboard map** shows the bound keys on a layout.

![PC control guide: keyboard and mouse layout](docs/media/controls-keyboard-mouse.jpg)

### Wii Remote on a DolphinBar

A Mayflash DolphinBar works in two of its modes (set it with Home + Up or Home + Left on the bar; the LEDs show the mode):

- **Game Controller mode (Home + Up, LEDs 1-4):** the remote shows up as a gamepad. The d-pad, 1, 2, A, B, Minus, Plus and
  Home are buttons, the nunchuk stick is the left stick and the IR pointer is the right stick, so pointing the remote
  steers the camera. Z and C are the two triggers.
- **Keyboard and Mouse Game mode (Home + Left, LEDs 1 and 4):** the IR pointer is the mouse (Mouse camera and Mouse combat
  from the preset above), A and B are the mouse buttons and the nunchuk stick sends the arrow keys: bind them under
  Controls -> Keyboard map.

The bar sends no motion data in either mode, so Motion controls stay off with it. Its Wii Remote Emulator mode (Home + Right)
is not supported.

| Input | Action |
|---|---|
| W A S D | move |
| Mouse | camera, aiming |
| Left click | click and drag in a direction to slash, or click and release to thrust. shake horizontally to do a spin attack, or vertically to do a fatal blow. |
| Middle click | thrust |
| G | point sword with mouse without attacking, raise or lower bomb flowers, strum harp (basically anything you would use the right stick for that isn't camera or sword-related) |
| Right click | target; with **RMB shield bash** on and your shield raised, a fresh press also bashes |
| C | raise shield and shield bash |
| Mouse 4 (held) | aim the item, then left click uses it |
| Shift / Space / E / F | sprint / jump / interact / item action |
| Q | L: target / hold; keeps the camera still while Free camera look is on |
| R | equipment wheel |
| T | adventurer's pouch |
| Tab / M | inventory / map |
| Esc | overlay menu |
| 1 | D-pad up (look/dowse) |
| 2 | D-pad right (help) |
| 3 | D-pad down (Fi, call Loftwing) |
| 4 | D-pad left |

## Local memory bridge (experimental)

A port on this PC that tools such as an Archipelago client can use to read and write chosen parts of the game's memory. It is
off by default, listens on `127.0.0.1` only and needs a token. Switch it on on the Randomizer page; see [docs/bridge.md](docs/bridge.md).

## Randomizers (experimental)

The **Randomizer** page (start screen and F1 menu) turns your game files into a randomized Skyward Sword HD in one press. SkywardRecomp has no randomizer of its own: it fetches sshd-rando (the SSHD randomizer, needs the 1.0.1 update), runs it on your own game files, installs the result and builds the game code for it. Nothing of your game is sent anywhere.

1. Pick a **style** on the first page: Beginner, Classic, Adventure or Chaos (or one of your own, saved under Customize). A style is a complete set of settings, so a beginner never has to read a single option.
2. Press **Create my game**. The first time it downloads the randomizer (about 100 MB) and prepares the game files it needs (3 GB; the music and the films are left out). Then it makes a world from the seed and settings, installs it, and has the game code built. After that a new game takes about a minute plus the build. Your normal game and its saves are never touched: a randomized game keeps its saves apart.
3. **Your games** lists what you made: **Switch to this** installs it and builds its game code (only one randomized game is on at a time), **More** copies a share code for a friend, reuses its settings, opens its spoiler log, or deletes it.
4. **Customize** has everything the generator offers, in plain groups: the basics, shuffled items, dungeons and keys, entrances, starting gear, difficulty, hints, shortcuts, look and sound, expert tricks, skipped places, and a search over all of them. Every setting has a **Random** choice. Starting gear and skipped places are lists you edit. **Undo changes** goes back to the style you started from; **Save as style** keeps your set on the first page; **Share** copies a code (paste it with **Paste their code** on another PC to play the same world), or reads a settings file from sshd-rando.
5. **Advanced tools** has the randomizer program (update, folder), the Archipelago connection for playing with friends (the port, code and memory ranges are under **Show connection details**) and other ways to play.

A seed (type one or leave it empty for a new one every time) is the text a game is made from: the same seed and settings give the same game. Codes from friends need the same randomizer version. A folder made by any other randomizer's own patcher still installs on the Mods page (**From Folder**). For the Archipelago world, turn on **Archipelago connection** under Advanced tools and give the client the details from **Show connection details**.

Experimental. The game code builder lifts the patched `main`, `sdk` and the mod's own module (`subsdk8`); a seed made by the generator has been played. The module is not initialized the way the console's loader does it, and the Archipelago client still needs an adapter for the bridge.

## Texture packs (Vulkan, experimental)

Download the pack from its author's page. The start screen's **Textures** page links Henriko Magnifico's 4K pack in its
**Get the 4K pack** row; the app never downloads, bundles or ships a pack.

Open **Textures** on the start screen, press **Install from zip...** or **Install from folder...** and pick what you
downloaded. The whole download is fine: the launcher looks through it and keeps the texture files, so you don't have to
find the textures folder yourself. Restart the game afterwards. The log shows a `[texpack] N pack file(s) in ...` line,
then `[texpack] replaced ...` lines as textures swap in.

**Replace textures** turns replacement on or off. **Size cap** sets the largest uploaded image (Full, 2048 or 1024);
lower sizes save VRAM. Each installed pack has its own enable toggle, **Open folder** and **Remove**. The switch and the
cap apply at the next launch. Texture packs need the Vulkan renderer: they're experimental and don't load with Metal
yet.

Power users can skip the launcher. Put DDS or PNG files in `textures/` under the data root (next to `extracted/` and
`save/`); subfolders are scanned too. Filenames follow Kenji-NX: `<prefix>_<32 hex XXH3-128>_<w>x<h>x<d>.dds`, for
example `tex2d_99aa06d3014798d86001c324468d497f_1024x1024x1.dds`. A PNG is found by its hash and uploaded at the
pack's size (a smaller PNG stays at the game's size), with mips from the pack or resampled from level 0; the size cap
clamps it. A DDS uploads block for block at its own size, so its dimensions must be a power-of-two multiple of the game
texture's. Only BC1, BC3, BC5 and BC7 files matching the game texture's format are used; depth textures are never
replaced. The first 20 replacements are logged as `[texpack] replaced <texture> with <file>`, then the total at exit; a
missing file or a wrong format is logged once and the game texture is kept. Kenji-NX's level/slice form (`..._0x0.dds`)
is accepted too.

### ReShade presets (Vulkan, experimental)

The Henriko download also carries ReShade presets and their shaders. The same **Install from zip...** or **Install from
folder...** step copies them into `reshade/` under the data root; nothing from the download is bundled with the app.
The app itself ships a small MIT-licensed starter set (the **SkywardRecomp_Subtle** and **SkywardRecomp_Glamarye**
presets with the shaders they use: Deband, CAS and Glamarye Fast Effects), copied into `reshade/` the first time it runs
and never over a file you have. Its authors and licenses are in `reshade/NOTICES.md`.
Open **Visuals** on the start screen, switch **Post-processing** on and pick a preset by its file name. It applies live,
on the game picture only, so the menu and on-screen text are never graded. The line under the switch reports what
compiled and names any technique that failed. It's off at every launch and needs the Vulkan renderer; Metal has no
post-processing yet.

## Legal

- Code in this repository: MIT, see [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
- The license does not cover Nintendo's game or trademarks.
- Do not open issues or PRs containing game files, keys, extracted data or instructions for obtaining them.

## Credits

SkywardRecomp stands on the work of these projects. Thank you.

- **[LAS Recomp](https://github.com/peiikai/LASRecomp)** by Peiikai: the base of this project (recompiler pipeline,
  runtime, HLE services, Vulkan backend). MIT.
- **nxnative** and **MacNativeGames**: the runtime and target layer that LAS Recomp builds on (see
  `ss-reference/COPIES-mac-port.md` for exact sources). MIT.
- **Ryujinx**: Maxwell shader translator sources (`third_party/ryujinx`). MIT.
- **[Kenji-NX](https://git.ryujinx.app/projects/Kenji-NX)**: texture-pack filename scheme and XXH3-128 identity (`runtime/nvn/xxh3_128.c`). MIT.
- **[Dear ImGui](https://github.com/ocornut/imgui)** by Omar Cornut. MIT.
- **[SMAA](https://github.com/iryoku/smaa)** by Jorge Jimenez et al.
- **[NVIDIA DLSS](https://github.com/NVIDIA/DLSS)**: the DLSS / DLAA upscaler; its runtime (`nvngx_dlss.dll`,
  `nvngx_dlssg.dll`, `libnvidia-ngx-dlss*.so.*`) is downloaded by the player, not bundled; it is under NVIDIA's license.
- **[AMD FidelityFX SDK](https://github.com/GPUOpen-LibrariesAndSDKs/FidelityFX-SDK)**: the FSR 3.1 / 4 upscaler; the Windows x64
  build loads the player's signed `amd_fidelityfx_*_vk.dll` (downloaded separately, under AMD's license). On Linux x86_64 the
  start screen installs a native library built from that DLL with **[fsr4up-vk](https://github.com/auz466/fsr4up-vk)** by
  Austin (MIT; `tools/build_fsr_native.sh`, published on its own release by `.github/workflows/fsr-native.yml`).
- **[RenHDrum](https://github.com/trzz1214/RenHDrum)** by Three-Dola: Switch HD Rumble for Pro Controller, DualSense and Xbox pads;
  the Windows x64 and Linux x86_64 builds embed its prebuilt library (v0.7.2, MIT OR Apache-2.0; `RenHDrum-LICENSE.txt`).
- **[RenderDoc](https://renderdoc.org)** by Baldur Karlsson: used for GPU capture debugging.
- **[libnx / switchbrew](https://github.com/switchbrew/libnx)**: Switch OS structures and service references.
- **BIZ UDPGothic, Baloo 2, DejaVu** fonts: see `third_party/fonts/`.
- **[dav1d](https://code.videolan.org/videolan/dav1d)**: the CPU AV1 video decoder (BSD-2-Clause), linked through FFmpeg for
  the optional AV1 movie video setting.
- **[SDL_GameControllerDB](https://github.com/mdqinc/SDL_GameControllerDB)**: the gamepad mappings for the Mayflash DolphinBar
  (`runtime/dolphinbar_map.h`; zlib licence, Copyright (C) 1997-2025 Sam Lantinga).
- **[Kenney's Cursor Pack](https://kenney.nl/assets/cursor-pack)** by Kenney. CC0: the in-app mouse cursor (`runtime/ui/assets/cursor.png`).

Not affiliated with any of the above or with Nintendo.

## Support

SkywardRecomp is free and always will be. If it is useful to you, you can buy me a coffee:

- Ko-fi: <https://ko-fi.com/ramaas8>
- GitHub Sponsors: <https://github.com/sponsors/Ramasanjaya22>

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

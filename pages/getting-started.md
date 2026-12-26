# Getting started

This page gets MeshBench installed and open. From there,
[your first simulation](first-simulation.html) is fifteen minutes to a real
network relaying real packets, and
[the concepts page](concepts.html) explains what is real and what is
modelled.

## What you need

- **Linux, macOS or Windows**, 64-bit. On Linux, glibc 2.35 or newer: Ubuntu
  22.04, Debian 12, RHEL 9, or anything more recent.
- **A display and a GPU.** The CPU path gives the same answers more slowly,
  so a machine without a usable GPU loses time rather than features.
- **RAM**: about 500 MB for the application, plus roughly 10 MB per simulated
  node. The 378-node network wants about 4 GB free.
- **Disk**: up to 200 MB for the application, and a cache that grows with the
  firmware builds, terrain and map tiles a session uses. The largest shipped
  network covers Scotland and Ireland, and the ground under its links is
  roughly 500 MB of terrain.
- **A connection on first use.** Firmware builds, terrain and board images
  are fetched once and kept. MeshBench names each build and board image and
  its size before fetching it; terrain is fetched as the links of a network are
  measured, unless Settings, Map and ground is set to **Flat ground only**. See
  [When something has not been downloaded](meshbench-3.html#when-something-has-not-been-downloaded).

## Install

The [download page](https://meshbench.github.io/download/) picks the right
file for the machine it is read on. Every file is also on the
[releases page](https://github.com/MeshBench/meshbench/releases).

| System | File | Then |
|---|---|---|
| Windows | `.msi` | Run it. MeshBench is in the Start menu. |
| macOS | `.dmg` | Drag MeshBench to Applications and open it. |
| Linux, Debian or Ubuntu | `.deb`, or `apt install meshbench` | MeshBench is in the desktop's launcher. |
| Linux, anything else | `.AppImage` | Make it executable and run it. |

Each system has a page that goes through it step by step:
[Windows](windows.html), [Linux](linux.html) and [macOS](macos.html).

There is nothing to configure afterwards. Whatever a feature needs beyond the
installer is fetched by MeshBench itself when the feature is first used.

Each installer comes in two forms, and the name says which. **bundled**
carries the emulators with it, so an emulated board boots on first run.
**compact** is the application alone, about a quarter of the size, and
fetches an emulator when a board first needs one. With `apt` and
`brew install --cask meshbench` the plain name is the compact build, because
a package manager downloads it again at every release; `meshbench-bundled` is
the other one.

What draws the window differs by system, and matters only when it is missing:

- **Windows** uses WebView2, which Windows 11 has and Windows 10 receives
  through Windows Update.
- **Linux** uses WebKitGTK 4.1. The `.deb` installs it as a dependency and
  the AppImage carries its own. The plain `.tar.gz` and `.zip` archives carry
  neither. Start them with `start-meshbench.sh`, which opens MeshBench or names
  the libraries this computer lacks and the command that installs them.

The [per-platform notes](https://github.com/MeshBench/meshbench/blob/main/docs/install.md)
cover the macOS and Windows signing caveats.

## Two programs

The installer puts two programs side by side.

**`meshbench3`** is the MeshBench window, and what the Start menu, the macOS
application and the desktop launcher open. `meshbench3 -version` says which
build it is.

**`meshbench`** is the command line: headless runs, the tools, and what the
Python, Go and Node clients launch. The [CLI reference](reference-cli.html)
lists what it does. `meshbench workbench` opens the older window, which some
pages of this manual still describe; each of those pages says so at its top.

## The first launch

![The start screen: six goals, and the shipped networks under them](images/v3-start.png)

The window opens in **Guided**, on the start screen, with a small shipped
network behind it. Nothing has been downloaded yet, so the chip in the top
bar reads *56 nodes missing a build* rather than *Real firmware*.

Pressing play, or starting a goal that needs the firmware, shows what is
missing and how large it is. **Download and play** fetches it and starts the
run. **Not now** changes nothing. If the build arrives some other way while the
question is up, the run starts without waiting for an answer.

You are ready for [your first simulation](first-simulation.html).

## Finding the manual again

Settings, Help holds the keys, what every run assumes, and this manual, which
it can keep a copy of on this computer. See
[Help and the manual](meshbench-3.html#help-and-the-manual).

## Next

- [Your first simulation](first-simulation.html): load a real network, boot
  the firmware, watch a flood.
- [Guided](guided.html): the six goals on the start screen, step by step.
- [What is real, and what is modelled](concepts.html): the mental model, and
  the project's terminology.
- [Shipped networks](fixtures.html) if you want a bigger or more realistic
  mesh.
- The [CLI reference](reference-cli.html) for everything the binary does
  without a window, and [Settings](settings.html) for what the application
  remembers.
- [External tools](tools.html) for what MeshBench looks for on the machine:
  Wireshark, SDR++, the emulators, and what happens when one is missing.

## If it will not start

| symptom | cause |
|---|---|
| `version GLIBC_2.35 not found` | the distribution is older than the floor above |
| `Cannot set swap interval` | harmless, printed when the compositor declines vsync |
| a window opens and stays black | no usable GL driver; install your vendor's Mesa or driver package |

One bundle oddity worth knowing before rearranging files:
`qemu-system-xtensa` (the board emulator, used later by
[emulation](emulation.html)) is a symlink on purpose. QEMU resolves its own
path to find its data files, so a bare copy of the binary will not run.

## Building from source, any platform

```console
git clone https://github.com/MeshBench/meshbench
cd meshbench
go build ./cmd/meshbench
```

That produces a binary called `meshbench`, the same program the release
ships.

Needs Go 1.25 and a C toolchain with GL and X11 development headers, because
the UI is cgo. On Debian and Ubuntu:

```console
sudo apt install gcc pkg-config libgl1-mesa-dev xorg-dev
```

## macOS and Windows

Neither installer is signed yet, so the first launch needs the usual
unsigned-app step, described for each system in the
[install notes](https://github.com/MeshBench/meshbench/blob/main/docs/install.md).
Emulated boards run on all three systems. Each runs on one processor core, so
the speed they reach is the computer's.

## Where files are kept

| | Linux | what is in it |
|---|---|---|
| Settings | `~/.config/meshbench` | preferences, saved networks and boards, and unsaved work being kept |
| Downloads | `~/.cache/meshbench` | firmware, terrain, map tiles, emulators |
| The window's own | `~/.cache/meshbench3`, `~/.local/share/meshbench3` | what the web view that draws the window keeps |

Removing the package leaves these, so installing again finds everything where
it was. Delete them to start afresh; saved networks go with the first.

# External tools

MeshBench runs real MeshCore firmware. Native builds run as ordinary processes;
emulated boards need an emulator and the radio chip model it loads. This is what it
looks for, where, and why each version is pinned.

## Where tools are looked for

In this order:

1. The environment variable, if set
2. **Beside the MeshBench binary**
3. `~/.cache/meshbench/tools/`
4. `PATH`

`PATH` is last, and on a desktop it is nearly useless. **A desktop application
is not launched from a shell**, so it inherits neither a useful `PATH` nor any
environment variables set in a shell profile. Emulation that works from a
terminal and fails when launched from the desktop is this ordering being wrong.

Beside-the-binary is what an installed bundle uses. The cache directory is what
a development checkout uses, and is where the installer puts anything it
downloads after the fact.

## The tools

| Tool | Environment variable | Needed for |
|---|---|---|
| `qemu-system-xtensa` | `MESHBENCH_QEMU` | emulated ESP32 nodes |
| `renode` | `MESHBENCH_RENODE` | emulated nRF52 nodes |
| `virtual-sx1262` | `MESHBENCH_RADIO_LIB` | every emulated node, ESP32 or nRF52 |
| native firmware | `MESHBENCH_NATIVE` | every native node |

`virtual-sx1262` is the radio chip, a shared library the emulator loads:
`libvirtualsx1262.so` on Linux, `.dylib` on macOS and `.dll` on Windows. Every
emulated node needs it, so a machine with both emulators and no chip model
starts no board at all.

Renode also reads its board descriptions and peripheral models from a
directory called `renode-support`, which every release carries beside the
program. `MESHBENCH_RENODE_SUPPORT` names another one.

On Windows and macOS, a build for a Linux board runs in a small virtual
machine, which needs two more: `qemu-system-x86_64` (`MESHBENCH_LINUX_VM_QEMU`)
and `linux-vm`, its image (`MESHBENCH_LINUX_VM_IMAGE`).

`MESHBENCH_NATIVE` may name a **directory** holding one build per role, which
is what a scenario mixing roles needs. Naming a single binary overrides every
node regardless of role, so a mesh of repeaters and room servers quietly
becomes a mesh of one application.

## Why the versions are pinned

**QEMU** must carry MeshBench's SX1262 device and a working GPIO
implementation. Upstream's GPIO write handler is empty, and RadioLib drives chip
select as an ordinary GPIO rather than through the SPI controller, so a
distribution build produces a driver that reports no chip present. It must also
be configured with `--enable-gcrypt`, or the `esp32` machine will not
instantiate at all.

**Renode** must carry the SEVONPEND fix. Stock Renode asks whether a pending
interrupt could be *taken*, which a disabled interrupt never can, so published
nRF52 firmware sleeps for ever with its wake condition already true. A stock
Renode will start, load, run, and then hang in exactly the place the fix
addresses.

**Native firmware versions are per-role release tags**, not bare versions:
`repeater-v1.17.0`, `companion-v1.17.0`, `room-server-v1.17.0`. Asking for
`v1.17.0` resolves nothing and reports that no native builds were published,
which points at the release rather than at the string.

**Board images are not pinned here.** They are fetched from MeshCore's own
releases at run time and cached, because they change every release and bundling
them dates the installer.

## What a release carries

Every download comes in two forms, and its name says which.

| | bundled | compact |
|---|---|---|
| MeshBench: the window and the command line | yes | yes |
| `virtual-sx1262`, the chip model | yes | yes |
| `renode-support` | yes | yes |
| `qemu-system-xtensa` and `renode` | yes | fetched when first needed |
| `qemu-system-x86_64`, for a Linux board's build | yes, on Windows and macOS | fetched when first needed |

This holds for every format: the installers, the AppImage, the `.deb` and the
archives. A compact install that has fetched the emulators does everything a
bundled one does. Settings › Resources lists each tool, says where the one in
use was found, and fetches those that are missing (`resource.fetch`).

The emulators keep the directories they unpack into, and the lookup searches
those as well as the program's own directory: `qemu/bin/` and the versioned
`renode*-portable/`. A Windows zip cannot carry a symbolic link, so nothing
depends on one.

## What is checked, and when

A missing tool is reported **before** a run rather than during one, and the
error names the tool, which boards stop without it, where to download it and
the variable that points at another copy. "`qemu-system-xtensa` not found" on
its own sends people to their package manager for a build that will not work.

The firmware library offers builds for every board with a wiring profile. Where
no check of a board has passed, Play says that nobody has seen it run, and
**Run it anyway** starts it. [Which boards have been
run](emulation.html#which-boards-have-been-run) has the measured list.

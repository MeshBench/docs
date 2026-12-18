# The firmware library

Every build MeshBench knows about, whether it is on this machine or merely
published, and what each node is running.

![The firmware library: every build, its role, size and how many nodes run it](images/firmware-library.png)

Three parts of it, in reading order.

**Filters and search.** `on disk only` hides everything that would need a
download, `boards only` hides the host builds, `native only` does the reverse.
The search box matches role, version or board, because those are the three
things people actually look for: they type `1.17`, or `companion`, or the board
on the desk.

**The key.** `native` in green is a build compiled for this machine.
`board` in orange is emulated hardware: the image people flash, run unmodified
inside an emulator. The count beside it is how many builds the catalogue knows.

**Storage, and the button that saves an afternoon.** `wipe every node's
memory` deletes the persisted per-node state. Nodes keep their identity and
preferences between runs, as hardware does, and that is a trap when comparing
two firmware builds: **saved preferences beat a compiled default**, so a node
that has run before loads its old value and never reaches the changed one. Both
arms of a comparison then return identical numbers and the change looks inert.
Identities regenerate from the run seed, so a wipe costs nothing but the next
boot.

## Columns

| column | meaning |
|---|---|
| role | the MeshCore application: `simple_repeater`, `companion_radio`, `simple_room_server` |
| version | a per-role release tag, `repeater-v1.17.0`, not a bare `v1.17.0` |
| board | `native` for a host build, or the board an emulated image is for |
| on disk | size if it is here, or a `download` button if it is not |
| in use by | how many nodes in the current scenario run it |

**A board image's role carries its transport.** Upstream publishes a companion
once per way of talking to it, so one board has a `companion_radio_usb` and a
`companion_radio_ble` and they are different images for the same application.
The role column says which, because picking the wrong one gives a node that
boots, runs and cannot be reached: a build listening on Bluetooth answers
nothing on the serial port.

Native builds have no such split. The host binary is reached over a pseudo
terminal whatever it is, so its role is the bare `companion_radio`.

**Versions are per role.** Upstream tags one role at a time and so do the native
builds, so `companion-v1.17.0` and `repeater-v1.17.0` are different releases.
Asking for a bare `v1.17.0` resolves nothing and reports "no native builds
published", which points at the release rather than at the string that caused it.

## Assigning firmware

`use for role` sets every node of that role to that build. It never changes what
a node *is*: a companion asked to run a repeater build would be a different node
type, so the button is scoped to the role and says so.

For an emulated board image the same button applies, with one thing worth
knowing before pressing it: **every node it lands on becomes its own emulator**,
running in real time and costing about a core. The tooltip says how many nodes
that would be. Eight saturate a twelve-core machine, and past that nothing
reports an error - boots stretch and simulated time falls behind the wall clock,
which reads as a mesh that has gone quiet.

## Getting a build in from outside

A branch build, a patched image or somebody else's binary can be imported
directly. From a MeshCore checkout that uses PlatformIO, `tools/platformio/`
carries a post-build hook that hands the image over automatically, so building
and testing is one keypress:

    extra_scripts = post:meshbench.py

It reads the board and role out of the environment name and names the build
after the branch it came from, so two local builds appear separately rather than
overwriting each other.

A build that is not MeshCore, or that has no console, is marked so in its own
window: turn off *takes MeshCore's console commands*, or pass `dialect` to
`firmware.import`. Nodes running it are then not sent MeshCore's provisioning
lines, which they would refuse one by one; see
[running real firmware](firmware-integration.html#firmware-that-is-not-meshcore).

## Flashing a blank board

**System > Firmware > Blank board** puts a board on the mesh as it comes out of
the box and plugs it into this computer over USB, so a web flasher writes
MeshCore onto it as it would onto real hardware. What was written then goes into
the library as a build for that board.

![The Blank board tab with a RAK4631 powered up: plug it in, flash it from the MeshCore web flasher, keep what it wrote](images/blank-board-nrf52.png)

A mesh has to be open first: the board joins it beside the first node, with its
radio, and runs on the mesh's clock.

### Steps

1. Choose the board and press **Power it up blank** (`usb.blank`). The list
   (`usb.blank.boards`) holds the boards that can be: an ESP32 whose USB serial
   chip is recorded in its profile, and an nRF52 whose bootloader MeshBench
   fetches, the RAK4631.
2. Press **Plug it in** (`usb.plug`). The operating system asks for its
   password, then a new serial port appears.
3. Open the [MeshCore web flasher](https://flasher.meshcore.io/) in Chrome or
   Edge, choose the board and the firmware, and pick the board's port when the
   browser asks.
   - **ESP32:** tick **Erase device**. A blank board has no bootloader, so it
     needs the whole merged image from address 0.
   - **nRF52:** press **Enter DFU mode** first, then **Flash!**. The browser
     asks for the port both times.
4. When the flasher says it is done, the board starts what was written.
   - **ESP32 with its own USB port:** the flasher's reset starts it.
   - **ESP32 with a CP2102 or CH9102 bridge:** press **Press its reset button**.
     The flasher's closing reset pulses RTS with DTR still high, which the
     board's reset circuit ignores, as it does on the real board.
   - **nRF52:** its bootloader starts the new application itself.
5. Choose what was flashed, or leave it to be read from the image, and press
   **Keep it in the library** (`usb.blank.finish`).
   - **ESP32:** the build is the merged image from address 0.
   - **nRF52:** the build is the application the bootloader committed, stored as
     a UF2 at the address it was linked for, the form MeshCore publishes.

`usb.blank.state` says whether a blank board is powered up and whether it has
started from its flash.

### nRF52 boards

A blank nRF52 board is its bootloader and nothing else. Its flash holds the MBR,
the SoftDevice the bootloader runs on, and the board's own bootloader, with no
application. The **Board bootloader** is fetched in [Resources](resources.html)
first; where the maker's file is only the bootloader, the **SoftDevice** is
too. The bootloader waits on the chip's own USB port under its own USB ids,
and takes the flasher's serial DFU there.

| Board | USB ids in DFU mode | Bootloader |
|---|---|---|
| RAK4631 | `239a:0029` | RAK 0.4.4 |
| Heltec T114 | `239a:0071` | Heltec HT-n5262 0.9.0 |
| Seeed XIAO nRF52840 | `2886:0044` | Adafruit 0.11.0 |
| SenseCAP Solar P1 | `2886:0044` | Adafruit 0.11.0, the XIAO nRF52840's |

The Heltec T096 and Mesh Solar are not offered: their maker publishes no
bootloader for them.

**Enter DFU mode** is the 1200-baud touch: the flasher opens the port at 1200
baud and closes it. The touch reaches the board's own USB port as it does on a
cable, and MeshCore answers it as on a real board, restarting into its
bootloader within a second. Use this to reflash a board that is already running
MeshCore; `adafruit-nrfutil dfu serial --touch 1200` sends the same touch. A
board already in its bootloader ignores it.

Anything sent to a bootloader before a flash starts, such as a line typed in a
terminal, is answered, and the answer waits on the port. A flasher that opens
the port next reads it as the reply to its own first packet and fails with
"The device has been lost". Reset the board (`board.reset`) and flash again.

A RAK4631 application of about 450 kB takes about 30 seconds to write. The board
keeps its flash across resets, as a real board does: after a reset (`board.reset`) it
starts the application the bootloader last committed, with the same identity.

### Plugging in, by operating system

| system | what plugs it in |
|---|---|
| Linux | the system's `usbip` command and its `vhci-hcd` module; the port is `/dev/ttyACM*` for the chip's own USB port, `/dev/ttyUSB*` for a CP2102 |
| Windows | [usbip-win2](https://github.com/vadimgrn/usbip-win2); the port is a COM port |
| macOS | nothing: macOS has no USB/IP client, so the board is served but cannot be plugged in here |

### What it refuses, and why

| message | why |
|---|---|
| open a mesh first: a blank board joins one, on its radio | the board is a node on the mesh, and needs one to join |
| *board* has no bootloader MeshBench can fetch yet, and a blank nRF52 board is only its bootloader | only the RAK4631's bootloader is known; another nRF52 board has nothing to boot |
| a blank nRF52 board is its bootloader, and this one's has not been fetched - download it in Resources first | the board's flash is built from the fetched bootloader |
| this board's bootloader runs on SoftDevice s140 v*version*, which has not been fetched - download it in Resources first | the bootloader runs on the SoftDevice beneath it |
| which USB serial chip *board* carries is not recorded in its profile yet, so it cannot be plugged in as that board | a flasher and a driver choose what to do by the chip's USB ids |
| this computer has no usbip command: install your system's usbip package (usbip on Arch and Fedora, linux-tools-generic on Ubuntu) | Linux attaches the board with that command |
| this computer has no usbip command: install usbip-win2, the signed USB/IP driver for Windows | Windows attaches the board through that driver |
| darwin has no USB/IP client, so a node cannot be plugged in as a USB device here; serve it over TCP or as a virtual serial port instead | macOS has no way to attach a USB/IP device |
| not kept: only the application was written, at 0x10000, with no bootloader before it | an ESP32 flashed without **Erase device**; a blank board cannot start it, so flash it again with the box ticked |
| not kept: nothing has been flashed onto it yet | the flasher has not written an image, or on an nRF52 the bootloader has not committed one, which it does only once an update has finished |

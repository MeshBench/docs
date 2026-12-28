# The firmware library

**Settings > Firmware** shows what the open network runs, whether anything
newer is out, and every build there is for each board, published or already on
this computer.

![The Firmware page: what the network runs at the top, then every build for a RAK 4631](images/firmware-library.png)

## What the network runs

The page is about one bench at a time, the one it was opened from. With more than
one open, **Nodes on** picks another: a Breadboard, or a network behind the one in
front. The lines below, the count beside each build and **Use on…** are all that
bench's nodes.

**On** and the bench's name has one line for each build in use: how many nodes run it,
its version, and where it stands (`firmware.fleet`).

| the line says | what the button does |
|---|---|
| The newest release | nothing to do |
| Not checked for a newer one | **Check for new releases** asks each publisher. Nothing is asked until it is pressed |
| v1.19.0 is out | **Update 8** downloads it, sets those nodes to it and restarts the running ones |
| Not downloaded, so these cannot start | **Download** fetches the build they are set to |
| Not on this computer, and nobody publishes it | **Use v1.19.0** sets them to a build that can be had |
| Your own build | nothing: a build from a file has no newer release |

**Update all** does every line that has something newer. Pressing the version
opens the builds for that board.

**Check for new releases** asks every [source](#sources) what it has published
(`firmware.sources.check`). MeshBench asks at no other time, and the page says
when it last did.

## Finding a build

Pick a device down the side. **This computer** is MeshCore built for the
computer itself: a whole network can run it, and a run repeats exactly. Under
it are the boards with builds already here, with how many, and then the rest.
**Every device** shows them all together, and **Show … it cannot run** adds
the boards MeshBench does not emulate, whose builds are for flashing onto a
real one.

Each line is one publisher's build of one program, newest first. Two releases
show, and **more releases** opens the older ones.

![The builds for a RAK 4631, filtered to Bluetooth companions](images/firmware-filters.png)

| filter | what it keeps |
|---|---|
| Search | a board, a publisher or a version, on every device at once |
| Source | one publisher, or **Your own builds** |
| Repeater, Companion, Room server | that program |
| Other | everything else: sensors, observers, forwarders and modems |
| Connects by | for a companion: USB, Bluetooth or Wi-Fi |
| Downloaded | only what is on this computer |

**A companion is published once for each way of talking to it**, and they are
different images for the same program. A Bluetooth companion says nothing on
the serial port, so a node on the wrong one boots, runs and cannot be reached.
Some projects publish one companion with more than one way in: ZephCore's for
the Heltec V4 answers over USB and over Bluetooth. **Connects by** lists a build
by what its name says.
A companion for this computer has no such split.

:::ways
::gui
**Settings > Firmware > Builds**: the device list and the filters.
::socket
```json
{"id":1,"method":"firmware.devices","params":{"role":"repeater"}}
{"id":2,"method":"firmware.shelf","params":{"device":"RAK_4631","role":"companion","variant":"ble"}}
```
::python
```python
for line in wb.firmware.shelf(device="RAK_4631", role="companion", variant="ble"):
    print(line["source_name"], line["builds"][0]["label"])
```
:::

## Putting it on nodes

1. Press **Download** on the build. The file is held to the checksum its
   publisher gives, where there is one.
2. Press **Use on…**. The nodes of that role are listed with what each runs
   now.
   They are the nodes of the bench picked under **Nodes on**.
3. Tick the nodes and press **Use on … nodes** (`firmware.set` with `nodes`).
   The running ones restart on it.

![Use on…: the repeaters, what each runs, and the button that sets them](images/firmware-use-on.png)

A Breadboard runs two emulated boards at once, and refuses a third tick with
*2 emulated boards run at once. Tick 2 or fewer.* A board nobody ticked goes back
to this computer to make room.

For a build for this computer every node starts ticked. For a board's build
none does, because **each node becomes its own emulator**, running at about
real time and costing about a processor core. One or two at a time is what a
computer keeps up with. Past that nothing reports an error: simulated time
falls behind the clock on the wall, which reads as a mesh gone quiet.

A build never changes what a node is. A companion is not offered a repeater's
build, and the panel says when no node of that role is on the network.

### What a build needs

**Edit** on a build holds what MeshBench has been told about it. It is there
before the build is downloaded too, and on a build only real hardware can run,
where giving it a board can be all it needs.

| setting | what it does |
|---|---|
| Board | the board the build is for |
| Type | the program it is. On a downloaded build only |
| Bootloader | what the board starts it behind: the usual one, or [a file of your own](custom-bootloaders.html) |
| A card to start | gives every node running it a memory card |

What is set before a download is kept for every build of that program for that
board from the same source, later releases too (`firmware.source.needs`). On a
downloaded build, **Same board, bootloader and card for later releases** does
that as well as changing the build (`firmware.update`).

On a downloaded build, **Edit** also has its name, notes and file, and
**Delete**, which removes it from this computer.

### Finding a build for one node

**More firmware**, beside a Breadboard part's **Build** and in a node's
**Change build**, opens this page on what that node can run: its board and its
role, from every publisher.

1. Press **More firmware**.
2. Press **Use on** the node beside a build. One that is not on this computer
   is downloaded first, and the page closes with the node on it.
3. Where the build is not listed, press **Check for new releases**, or add
   whoever publishes it under **Sources**. **Back to** the node leaves it as it
   was.

![The Firmware page opened from a repeater on a SenseCAP Solar, with a Use on Repeater button beside each build](images/v3-more-firmware.png)

### What a node remembers

Nodes keep their identity and preferences between runs, as hardware does, and
**a saved preference beats a compiled default**. A node that has run before
loads its old value and never reaches the one a new build changed, so both arms
of a comparison return the same numbers. `node.wipe` puts one node back to
factory, and `firmware.wipe` does every one of them. Identities come from
the run's seed, so a wipe costs nothing but the next boot.

## Sources

**Sources** lists where builds come from, with how many each has and how many
run here. MeshCore's own releases, the builds for this computer, and five
projects come with MeshBench: jhuebert, EasySkyMesh, wadamesh, ZephCore,
which is MeshCore on Zephyr instead of Arduino, and mesh-rs, which is MeshCore
written in Rust. **Add a source…** takes a
GitHub owner and name, a publisher's web page, or a folder; [where firmware comes
from](meshbench-3.html#where-firmware-comes-from) has the steps and what it
refuses.

### Change a source

Press **Edit** on any source, one that comes with MeshBench included
(`firmware.source.edit`). Its boxes hold what it is made of, so an existing
source is also the example to write a new one from.

![A source open for editing: its address, its name, what is different about it, and Include pre-releases](images/v3-source-edit.png)

| box | what goes in it |
|---|---|
| GitHub owner/name, a web page, or a folder | `jhuebert/MeshCore`, a page's `https://` address, or a folder of builds |
| Call it | the name shown on its builds |
| What is different about it | a few words, shown here |
| Include pre-releases | offers a GitHub repository's pre-releases as well |

### Match names to boards

**Boards**, under **Edit**, lists every name the source gives its builds and the
board each one is (`firmware.source.names`). MeshBench matches the names it
knows. Those it does not know say **Choose a board…**, and their builds cannot
run until they have one.

- **To change one,** pick another board beside it. **Not a board here** keeps its
  builds from being offered for any. **Undo** goes back to what MeshBench made
  of the name.
- **To add your own,** press **Add a match**, type the name as the source writes
  it, and pick the board. It counts for builds the source has yet to publish.
- **A file whose name does not say what it is** has a second box. Pick its board,
  then what it is, such as **Repeater**.

Press **Save**. Builds matched by hand carry the source's name for them, so two
names matched to one board stay two builds.

A build made for another board starts only where the two have the same chip and
wiring. Matching it does not change what is in it.

### After a change

A new address is checked as soon as it is saved. Builds already downloaded stay.
**Put back as it came** undoes every change to a source that comes with
MeshBench. The addresses of MeshCore and **For this computer** stay as they are,
because their builds are filed as MeshCore's own.

### What a source has to publish

Files are read by their names, as MeshCore names them: the board, the program,
then the version.

```
Heltec_v3_repeater-v1.19.0-merged.bin
RAK_4631_companion_radio_ble-v1.19.0.uf2
```

| part | what it can be |
|---|---|
| board | the PlatformIO environment's board name, as in MeshCore's own releases |
| program | `repeater`, `companion_radio`, `room_server` or `sensor`, then `_ble`, `_usb` or anything else that tells two builds apart |
| file | for an ESP32 the merged `.bin`, for an nRF52 the `.uf2` |

The names ZephCore gives its Zephyr builds are read too. A file named another way is
listed under **Boards** in the source's **Edit**, to be [given a board and a
type](#match-names-to-boards).

A web page is read for its links to `.bin`, `.uf2` and `.zip` files kept on the
same site. A download is checked against its SHA-256 only where the page gives
one, as mesh-rs's does.

### mesh-rs

mesh-rs has no GitHub releases, so **Check** reads the downloads page on its
own site.

- **Its nRF52 builds need its own bootloader**, with SoftDevice s140 7.3.0, in
  place of the one the board's maker put there. Downloading one of these builds
  fetches that bootloader too, and a node running the build starts behind it.
  The node's **Device** controls name it, with *Comes with its build* beside
  **Came from** (`node.bootloader`). A build that runs behind the maker's
  bootloader gets the maker's.
- **Its ESP32 repeaters and room servers** carry their bootloader in the image.
- **Its T-Deck companion** runs as it is. It draws a new Bluetooth PIN for each
  pairing: press **Connect** on the node's Bluetooth card first, then [type the
  PIN the board shows](app-development.html#a-board-x27-s-own-bluetooth).
- **Its XIAO ESP32-S3 companion** starts and advertises over Bluetooth, and
  nothing can connect to it here: it asks for a PIN and has no screen to show
  one on. Its USB port carries its log and refuses companion commands.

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

### Browsing for your own builds

**Add your own**, at the top of **Settings > Firmware**, has **Browse…**, for
one file or several, and **Browse a folder…**, which reads every build under a folder five levels down,
such as a PlatformIO `.pio/build`. Nothing is imported yet: each file is read
first, from its bytes rather than its name, and shown as a row.

![Browse a folder: each file read, its board and application, whether it runs, and the nodes it fits](images/firmware-import-table.png)

1. Press **Browse…** or **Browse a folder…** and choose the files.
2. Read each row. Under the file's name is what it is: a UF2 and the address
   it starts at, which says the SoftDevice beneath it; a whole ESP32 flash
   image and its chip; an Intel HEX or ELF image; an update package; or a
   program for a computer. A file that will not run says why, in red.
3. Check the **Board** and **Application**. Both are read from the file's name
   where it follows MeshCore's naming, or from the folder PlatformIO built it
   in, such as `Heltec_v3_repeater`; otherwise the board is the one most of
   the bench's nodes of that chip are, and the application the one they all
   run. Change either, and the row is judged again.
4. **Nodes it fits** lists the bench's nodes on that board running that
   application. A node runs one build, so where two files fit it, the first in
   the table has it, and the later row says so.
5. Untick any file to leave out, then press **Import**. **Pin to matching
   nodes** pins each build to the nodes it fits, and **Restart them now**
   restarts the running ones on it rather than at their next start.

Intel HEX and ARM ELF images are stored as the UF2 an nRF52 board starts from,
so they boot exactly as a published build does.

An ESP32 board starts from its bootloader, so the application alone is not
enough. PlatformIO leaves the other two parts, `bootloader.bin` and
`partitions.bin`, beside `firmware.bin`, and MeshBench joins the three as an
upload to the board would. Choose `firmware.bin` as `pio run` made it: there is
no merge step.

:::ways
::gui
**Settings > Firmware > Add your own**: **Browse…** and **Browse a folder…**.
::socket
```json
{"id":1,"method":"firmware.inspect","params":{"paths":["/home/me/MeshCore/.pio/build"]}}
{"id":2,"method":"firmware.import_many","params":{"items":[{"path":"/home/me/builds/xiao.hex","board":"Xiao_nrf52","role":"simple_repeater","label":"my-fix"}],"pin":true}}
```
::python
```python
rows = wb.firmware.inspect("/home/me/MeshCore/.pio/build")
wb.firmware.import_many([{"path": r["path"]} for r in rows if r["runs"]], pin=True)
```
:::

**What it refuses, and why:**

- `an update package, which a running board takes over Bluetooth (Update over
  Bluetooth) rather than a build to start from` for a DFU `.zip`.
- `the application on its own, with no partition table: the release publishes
  the whole flash beside it, named -merged.bin or .factory.bin, and a build of
  your own runs with its bootloader.bin and partitions.bin beside it` for an
  ESP32 application `.bin` on its own.
- `built for nRF52840, and this is an ESP32-S3 board`, and the same for any
  other mismatch of chip and board.
- `starts at 0x..., which is neither the start of flash nor above a SoftDevice
  MeshBench has` for an nRF52 image linked elsewhere.
- `a program for Windows, and this computer runs Linux`, or `built for arm64,
  and this computer is x86-64`, for a program for another computer.
- `choose the application it is: repeater, companion, room server or sensor`
  where neither the name nor the bench says.

### Auto-reload on change

A build imported from a file can follow that file. Tick **Auto-reload on
change** in the import table, or in the build's own details, and whenever the
file changes the build is imported again and every running node on it
restarts, so a build that has just finished compiling is on the bench without
another step. **Reload now** does the same at once.

![A build's details: where it came from, Auto-reload on change and Reload now](images/firmware-build-reload.png)

The file is looked at every two seconds. A change is taken once the file has
stayed the same for one look, so a build still being written is not taken, and
only when its contents differ, so a build tool that rewrites an identical file
restarts nothing. A change made while MeshBench was closed is taken when it
next opens. The board keeps what its firmware stored, as a real board does when
it is reflashed. A new file that no longer runs on the build's board is
refused, and the build stays as it was.

:::ways
::gui
The build's details in **Settings > Firmware > Builds**: **Auto-reload on
change**, **Reload now**.
::socket
```json
{"id":1,"method":"firmware.watch","params":{"version":"my-fix","board":"Xiao_nrf52"}}
{"id":2,"method":"firmware.reload","params":{"version":"my-fix","board":"Xiao_nrf52"}}
```
:::

## A build that needs its own bootloader

A build runs behind the bootloader its board's maker ships, or behind one of its
own that is kept with it. **Edit** on a build has the choice, for every emulated
board.
[Custom bootloaders](custom-bootloaders.html) has that and every other way to put
one on a board.

## Checking a board

**Board checks** is what each board was last seen to do under one build, booted
in its emulator (`board.matrix`). **Check** runs one board, and takes a few
minutes (`board.probe`). Checks run one at a time, because several emulators at
once make a board late, and a late board looks like a broken one.

![The board checks: a row for each board and a tick for each thing it did](images/board-checks.png)

| column | what a tick means |
|---|---|
| Published | the build exists for this board, and its download is intact |
| Starts | the firmware started and stayed up |
| Radio, Sends | it put its own advert on the air |
| Hears | it received another node |
| Passes on | it forwarded somebody else's packet |
| Amplifier | the front-end module was switched in while it sent |
| Console | it answered a command typed at it |
| After idle | it still answered after 15 seconds of nothing |

Hovering over a cell gives what was seen. A board with no amplifier has a dash,
and a dot is something not checked. A board marked *check again* was checked
under another emulator than the one here, so its row is worth running again.

## Flashing a blank board

**Full > Connect > Plug in a blank board** puts a board on the mesh as it comes
out of the box and plugs it into this computer over USB, so a web flasher writes
MeshCore onto it as it would onto real hardware. What was written then goes into
the library as a build for that board.

[Connecting over USB and Bluetooth](usb-bluetooth.html) goes through it step by
step, with what each system needs first. This section is the detail behind it.

A mesh has to be open first: the board joins it beside the first node, with its
radio, and runs on the mesh's clock. `usb.blank.boards` lists the boards that can
be: an ESP32 whose USB serial chip is recorded in its profile, and an nRF52 whose
bootloader MeshBench can fetch.

What restarts a board after a flash depends on its USB:

- **ESP32 with its own USB port:** the flasher's reset starts it.
- **ESP32 with a CP2102 or CH9102 bridge:** press **Press its reset button**. The
  flasher's closing reset pulses RTS with DTR still high, which the board's reset
  circuit ignores, as it does on the real board.
- **nRF52:** its bootloader starts the new application itself.

What is kept depends on the chip. An ESP32's build is the merged image from
address 0. An nRF52's is the application the bootloader committed, stored as a
UF2 at the address it was linked for, the form MeshCore publishes.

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

A blank board takes a new bootloader over USB as well as an application:
[Custom bootloaders](custom-bootloaders.html#flash-it-over-usb) has the
commands.

### Plugging in, by operating system

| system | what plugs it in |
|---|---|
| Linux | the kernel's own `vhci-hcd` driver, with nothing to install; the port is `/dev/ttyACM*` for the chip's own USB port, `/dev/ttyUSB*` for a CP2102 |
| Windows | [usbip-win2](https://github.com/vadimgrn/usbip-win2), which **Get USB driver** fetches; the port is a COM port |
| macOS | nothing: macOS has no USB/IP client, so the board is served but cannot be plugged in here |

### What it refuses, and why

| message | why |
|---|---|
| open a mesh first: a blank board joins one, on its radio | the board is a node on the mesh, and needs one to join |
| *board* has no bootloader MeshBench can fetch yet, and a blank nRF52 board is only its bootloader | its maker publishes no bootloader, so the board has nothing to boot |
| a blank nRF52 board is its bootloader, and this one's has not been fetched - download it in Resources first | the board's flash is built from the fetched bootloader |
| this board's bootloader runs on SoftDevice s140 v*version*, which has not been fetched - download it in Resources first | the bootloader runs on the SoftDevice beneath it |
| which USB serial chip *board* carries is not recorded in its profile yet, so it cannot be plugged in as that board | a flasher and a driver choose what to do by the chip's USB ids |
| plugging in needs the system's password prompt (pkexec), which this computer does not have | attaching a USB device is an administrator's job on Linux, and pkexec is what asks |
| Windows needs a USB driver before it can see a board, and this computer does not have it yet | **Get USB driver** fetches it |
| a Mac has no way to see a node as a USB device | macOS has no way to attach a USB/IP device; serve the node over Wi-Fi or as a serial port instead |
| not kept: only the application was written, at 0x10000, with no bootloader before it | an ESP32 flashed without **Erase device**; a blank board cannot start it, so flash it again with the box ticked |
| not kept: nothing has been flashed onto it yet | the flasher has not written an image, or on an nRF52 the bootloader has not committed one, which it does only once an update has finished |

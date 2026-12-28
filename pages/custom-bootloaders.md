# Custom bootloaders

Every board starts in its bootloader, and the bootloader starts the firmware. A
board on the bench has its maker's bootloader unless it is given another. This
page is every way to give it one: your own, or one somebody publishes.

## Which way to use

| you want to | do this | stays with |
|---|---|---|
| run a build that needs its own bootloader | [choose it for the build](#choose-it-for-a-build) | the build, on every node that runs it |
| try a bootloader under a running node | [choose it on the node](#choose-it-on-a-node) | the build that node runs |
| work on a bootloader and rebuild it often | [choose it, and turn on auto-reload](#while-you-are-building-one) | the build |
| test flashing itself, as on a real board | [flash it over USB](#flash-it-over-usb) | that board, and the build you keep from it |
| test an update in the field | [send it over Bluetooth](#send-it-over-bluetooth) | that board |
| run mesh-rs | [nothing](#builds-that-bring-their-own) | the build |

The first two are the quickest. The bootloader is on the board as though a
debugger had put it there, and nothing has to be sent.

They work the same way on every board MeshBench emulates. What differs is where
the usual bootloader comes from, and the file:

| boards | the usual bootloader | the file to choose |
|---|---|---|
| ESP32 and ESP32-S3 | the one in the build's image | the `bootloader.bin` its build makes |
| RAK4631, Heltec T114, XIAO nRF52840, SenseCAP Solar P1 | the maker's, fetched in [Resources](resources.html) | a `.zip` or a `.hex` |
| Heltec T096, Heltec Mesh Solar | none: the firmware starts on its own | a `.zip` or a `.hex` |

## The file

### For an ESP32

The `bootloader.bin` that PlatformIO or ESP-IDF leaves in the build folder, for
the same chip as the firmware. MeshBench writes it over the one in the image and
leaves the rest of the flash alone, so what the firmware stored is kept. The
flash mode and size stay the board's, as they do when `esptool` writes one.

### For an nRF52

An nRF52 bootloader is installed together with Nordic's Bluetooth software, the
SoftDevice, so the file needs both in it. Either of these does:

- a `.zip` update package with a SoftDevice and a bootloader;
- a `.hex` with both, often named with `s140` in it.

A build of the Adafruit bootloader, or of a fork of it, makes both. The file named
`nosd` has no SoftDevice and is refused.

The SoftDevice has to be the one your firmware is made for, because the firmware
starts where the SoftDevice ends:

| firmware starts at | SoftDevice |
|---|---|
| `0x26000` | s140 6.1.1 |
| `0x27000` | s140 7.x |

## Choose it for a build

1. Put the firmware in the library: **Settings > Firmware**, then **Add your
   own**. [Getting a build in from outside](firmware-library.html#getting-a-build-in-from-outside)
   has the steps.
2. Press **Edit** on it.
3. Beside **Bootloader**, press **Choose bootloader…** and pick the file.

![A T-Deck build with Edit pressed: its board, its type, and its bootloader with Choose bootloader beside it](images/build-needs-bootloader.png)

Every node given the build starts behind that bootloader. MeshBench keeps a copy,
so the build still runs if your file moves. A build with nothing chosen says **The
one in its image** on an ESP32 and **The maker's bootloader** on an nRF52, and
**Use the image's** or **Use the maker's** goes back to it.

A build from a source can be given one before it is downloaded, the same way. It
goes with every later release of that program for that board. One that does not
fit a build is left off when it is downloaded, and MeshBench says so.

Stop the nodes running a build before changing it. To change it under a running
node, use the next way.

## Choose it on a node

1. Select the node and open **Device**.
2. Under **Beneath the application**, press **Choose bootloader…** and pick the
   file.

The node restarts behind it, and keeps what its firmware stored. The choice
belongs to the build the node runs, as above, so other nodes on that build start
behind it from their next start.

**Beneath the application** is also where to see what a board holds, whichever
way it got there.

| **Came from** | what it means |
|---|---|
| The image of its build | an ESP32 build's own bootloader |
| The maker's | the bootloader the board ships with |
| Comes with its build | chosen for the build, or published with it |
| Flashed or updated since | sent over USB or Bluetooth |

## While you are building one

Turn on **Auto-reload on change** in the build's details. MeshBench watches the
file you chose as the bootloader beside the file the build came from. When
either is built again, the nodes running the build restart with both.

This needs a build added from a file on this computer. **Reload now** does the
same once.

## Flash it over USB

This is the way a real board is flashed, with the same tool, so it tests your
package and your bootloader's own USB port too. [Connecting over USB and
Bluetooth](usb-bluetooth.html) has what each system needs. macOS cannot plug a
board in.

### A node that is running

1. Select the node and open **Device**.
2. Under **Beneath the application**, press **Flash over virtual USB**
   (`bench.serve` with `kind` `usb`), then **Plug it in**.
3. Send the bootloader to the port it names. `--touch 1200` resets the running
   board into the bootloader it has, which takes the package:

```
adafruit-nrfutil dfu serial --package my_bootloader.zip -p /dev/ttyACM0 -b 115200 --touch 1200
```

**Beneath the application** then names the new one. A bootloader for another
SoftDevice than the firmware was made for needs a firmware sent after it, the
same way.

![A node's Device controls: Flash over virtual USB beside Choose bootloader, and the port ready to plug in](images/node-flash-usb.png)

### A blank board, to keep as a build

1. Press **Connect > Plug in a blank board**, choose the board, and press **Power
   up**. **Flash over virtual USB** in a build's details opens the same page on
   that build's board.
2. Send the bootloader to the board's port:

```
adafruit-nrfutil dfu serial --package my_bootloader.zip -p /dev/ttyACM0 -b 115200
```

3. The board installs it and restarts into it. **Device > Beneath the
   application** names it.
4. Send the firmware, which the new bootloader takes:

```
adafruit-nrfutil dfu serial --package my_firmware.zip -p /dev/ttyACM0 -b 115200
```

5. Press **Keep it in the library**. The build is kept with the bootloader you
   flashed, so any node given it starts behind the same one.

On Windows the port is a `COM` port. The port can change when the board restarts.

The bootloader already on the board checks what it is sent. The makers'
bootloaders discard a package made without `--dev-type 0x0052 --dev-revision
52840`, and `adafruit-nrfutil` still ends with *Device programmed*. If the board
still holds the old bootloader, that is the first thing to check.

A bootloader that takes no updates over USB ends the USB way there: send the
firmware over Bluetooth, or give the node a build.

## Send it over Bluetooth

Open the node's **Connect** controls, press **Update over Bluetooth…** and choose
the `.zip`. It has to be a package for the bootloader the board holds now, which
**Takes updates** names. A bootloader arrives in the space the firmware was in, so
the board has no firmware afterwards: choose a build, or send one.

[Change a board's bootloader](tutorial-bootloader.html) goes through it with
OTAFIX, and [Updating a board over
Bluetooth](app-development.html#updating-a-board-over-bluetooth) has the detail.

## Builds that bring their own

mesh-rs publishes its nRF52 builds with the bootloader they need. **Download**
fetches both, and nothing has to be chosen. A bootloader you choose for one of
these builds takes the place of the one it came with.

## ESP32 boards

Choosing a `bootloader.bin` is the quickest. An ESP32's bootloader is part of
the flash image too, so there are three more ways to bring your own:

- **Add a merged image**, from address 0, with your bootloader in it. PlatformIO
  and `esptool merge_bin` make one.
- **Add the application's `.bin`** with your `bootloader.bin` and
  `partitions.bin` in the same folder. MeshBench joins the three.
- **Flash a blank board** over USB with your bootloader at its usual address: `0x0`
  on an ESP32-S3 and `0x1000` on an ESP32. **Keep it in the library** keeps the
  whole image.

## Going back

- **A bootloader chosen for a build:** press **Edit** on the build, then
  **Use the image's** or **Use the maker's**.
- **A bootloader flashed or installed by an update:** press **Put its build's
  back…** or **Put the maker's back…** on the node's **Device** controls, then
  **Put it back**.

Both keep what the firmware stored. A wipe (`node.wipe`) undoes an update as well,
and clears everything else on the board with it.

## From a script

:::ways
::gui
**Edit** on a build under **Settings > Firmware**, or the node's **Device** controls.
::socket
```json
{"id":1,"method":"firmware.update","params":{"version":"my-fix","board":"RAK_4631","bootloader":"/home/me/boot.zip"}}
{"id":2,"method":"node.bootloader_use","params":{"node":"Hill","path":"/home/me/boot.zip"}}
{"id":3,"method":"node.bootloader","params":{"node":"Hill"}}
```
::python
```python
wb.node("Hill").use_bootloader("/home/me/boot.zip")
print(wb.node("Hill").bootloader())
```
::go
```go
err := wb.Node("Hill").UseBootloader(ctx, "/home/me/boot.zip")
held, err := wb.Node("Hill").Bootloader(ctx)
```
:::

An empty path goes back to the maker's. `node.bootloader_restore` undoes an
update, and `usb.blank.finish` answers `bootloader` when it kept one.

## What it refuses, and why

| message | why |
|---|---|
| *file* is not a bootloader file: choose the .zip update package or the .hex its maker publishes | another kind of file was chosen |
| *file* holds no nRF52 bootloader | a `.hex` with nothing where a bootloader goes |
| *file* holds a bootloader without its SoftDevice: choose the file that has both, often named with s140 in it | the two are installed together |
| the package does not carry a SoftDevice and a bootloader | a `.zip` of a bootloader alone, or of an application |
| this bootloader comes with SoftDevice *version*, and the build is made for another, so the board would not start: choose the bootloader the build's maker names | the firmware starts where a different SoftDevice ends |
| *file* is not an ESP32 bootloader: choose the bootloader.bin its build makes | another kind of file was chosen for an ESP32 build |
| *file* is an application, not a bootloader: choose the bootloader.bin its build makes | `firmware.bin` was chosen, which sits beside it |
| *file* is a whole flash image, not a bootloader: add it as a firmware instead | a merged image has its bootloader in it already |
| *file* is a bootloader for ESP32, and this build is for ESP32-S3 | the two chips start differently |
| *file* is too large to be a bootloader: it would run into the partition table | the partition table is at `0x8000` |
| *node* is running *build* right now: stop it first | a build is changed while nothing runs it. The node's own **Choose bootloader…** restarts it for you |

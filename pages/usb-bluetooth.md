# Connecting over USB and Bluetooth

A simulated node connects to real software the way a radio does: as a USB device
on this computer, or over Bluetooth to a phone. This page covers what each
operating system needs first, a walk through USB on Windows, and both kinds of
Bluetooth.

| | Linux | Windows | macOS |
|---|---|---|---|
| USB | nothing extra; asks for a password | a signed driver, fetched from inside MeshBench once | not available: macOS cannot attach a virtual USB device |
| Bluetooth to a phone | nothing extra | nothing extra | nothing extra; macOS asks for permission once |
| A board's own Bluetooth | nothing extra | nothing extra | nothing extra |
| Instead of USB | TCP or a serial port | TCP | TCP or a serial port |

The other systems have their own pages: [Linux](linux.html#4-plug-in-a-board-over-usb)
and [a Mac](macos.html#5-in-place-of-usb).

## USB on Windows, step by step

These steps plug in a blank RAK4631 and flash it from the MeshCore web flasher.
The driver steps are done once per computer.

### 1. Power up a blank board

Open a network, then **Full > Connect > Plug in a blank board**. Choose the board
and press **Power it up blank**.

A board that needs something not yet on this computer offers it first. **Download
and power up** fetches everything listed, then powers the board up by itself.

![Two things to download: the renode emulator and the RAK 4631 bootloader](images/usb-needs-download.png)

### 2. Get the USB driver

Windows needs a driver before it can see a virtual board. When it is missing, the
panel says so and offers **Get USB driver**.

![The panel: Windows needs a USB driver before it can see a board](images/usb-get-driver.png)

1. Press **Get USB driver**. It downloads usbip-win2 (26 MB), a signed driver,
   and opens its installer.
2. Windows asks whether to allow the installer to make changes. Choose **Yes**.
3. Press **Next** through the installer. Its default choices are the right ones.
4. On the last page choose **No, I will restart the computer later**, then
   **Finish**.

![The first page of the driver's installer](images/usb-driver-1.png)

![The last page: choose not to restart, then Finish](images/usb-driver-2.png)

The panel notices the driver and changes to **Plug it in**. The driver stays
installed for next time; Windows removes it from **Settings > Apps**.

### 3. Plug it in

Press **Plug it in**. The panel turns to **Plugged in** and names the COM port.

![Plugged in: this computer sees Blank RAK_4631 as USB Serial Device (COM7)](images/usb-plugged-in.png)

Windows treats the port as the board's own USB chip, so it picks the driver it
would for a real one:

| Board | Its USB chip | Driver |
|---|---|---|
| RAK4631, Xiao S3 WIO | the processor's own USB port | part of Windows |
| T-Beam | CH9102 | part of Windows; Windows may fetch the maker's later, and either works |
| Heltec V3 | CP2102 | the maker's, which Windows usually fetches. If it does not, the panel offers **Get CP2102 driver** |

### 4. Flash it

1. Open the [MeshCore web flasher](https://flasher.meshcore.io/) in Chrome or
   Edge. Choose the board and the firmware.
2. On an ESP32 board, tick **Erase device**: a blank board needs the whole image,
   its bootloader included.
3. Press **Flash!** and choose the port that starts with **MeshBench Blank**.

![The browser's list of ports, with MeshBench Blank RAK_4631 (COM7)](images/usb-port-picker.png)

![The web flasher after writing: Flashing complete](images/usb-flashed.png)

### 5. Start it

| Board | What starts it |
|---|---|
| RAK4631, Xiao S3 WIO | it starts by itself |
| Heltec V3, T-Beam | press **Press its reset button** in the panel. The web flasher does not restart these, and a real one needs its button pressed too |

The panel says **Started from its flash**, and the board joins the mesh.
**Keep it in the library** saves what was written as a build. **Start another
board** goes back to the first step and leaves this one running.

## A board on the Breadboard

A board already on a Breadboard has a USB port too, whatever it is running. This
is the way in for an editor: the board is uploaded to and watched over the same
port as a real one.

![A board in focus, plugged in, with its port named](images/usb-bench.png)

1. Select the board and press **Focus on** and its name, in the strip under the
   bench. The board has to be running.
2. Under **USB port**, press **Give it a USB port**, then **Plug it in**. Linux
   asks for an administrator's password, as attaching any USB device does.
3. The section turns to **Plugged in** and names the port. On Linux it is
   `/dev/ttyUSB0` for a board with its own USB chip, such as the Heltec V3, and
   `/dev/ttyACM0` for one whose processor has the port, such as the T-Deck. On
   Windows it is a COM port. **For PlatformIO** has the line for
   `platformio.ini`, such as `upload_port = /dev/ttyUSB0`.

4. Upload from the editor, or from a web flasher. The board restarts on what was
   written.

The bench then shows the build as *flashed over USB*. **Unplug** takes the cable
out and leaves the board running. The verbs are `bench.serve` with `kind` set to
`usb`, and `usb.plug`.

## When USB goes wrong

| What happens | What to do |
|---|---|
| The browser lists no port | check that the panel says **Plugged in**, and that no other program has the port open |
| The flasher says **Failed to connect** | press **Retry**. If it repeats, unplug the board in the panel and plug it in again |
| The panel stays on **Plug it in** after the driver installs | open the page again. If it still does, restart Windows once |
| **Only the application was written** when keeping it | flash again with **Erase device** ticked |
| No driver can be installed on this computer | serve the node over Wi-Fi (TCP) from its **Connect** controls: a MeshCore app connects to it there, though a web flasher cannot |

## What is connected

![What is connected: a node with an app's port open, and the button that ends it](images/v3-connected.png)

**Connect**, **What is connected** lists everything on the other end of a node,
on the map and on the Breadboard: an app over TCP, a serial or USB port, a
phone, the workbench's own Bluetooth, and the bench's Wi-Fi. A filled dot is
connected, and an open one is waiting. **End** closes that one. Clicking the
node's name shows it. The verb is `connect.list`.

## Bluetooth

There are two kinds, and [App development](app-development.html#over-bluetooth)
covers both in full.

| | What it does |
|---|---|
| [Phone, over Bluetooth](app-development.html#over-bluetooth) | puts a node on this computer's own Bluetooth, so a phone's MeshCore app finds and connects to it |
| [A board's own Bluetooth](app-development.html#a-board-x27-s-own-bluetooth) | runs the emulated board's Bluetooth, with MeshBench playing the phone, PIN and pairing included |

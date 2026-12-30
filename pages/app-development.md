# Writing an application against a mesh

One command gives you a running network and an address to point a client at.

```
meshbench serve
```

```
fixture-fife-strict: 58 nodes, starting firmware

  tcp  127.0.0.1:36205
  node AngusOutlaw1, 56 nodes running real MeshCore firmware

  Point your client at that. Ctrl-C to stop.
```

Connect to that address and you are talking to a companion node's serial
protocol, byte for byte as the firmware produces it. Everything you send crosses
a simulated radio to real MeshCore firmware on every other node.

## What you are connected to

<figure>
<svg viewBox="0 0 740 220" role="img" aria-label="Your application connected to a simulated mesh">
  <rect x="12" y="60" width="132" height="76" rx="10" fill="var(--card)" stroke="var(--accent)"/>
  <text x="78" y="88" font-size="12.5" fill="var(--ink)" text-anchor="middle" font-weight="600">your app</text>
  <text x="78" y="107" font-size="10.5" fill="var(--dim)" text-anchor="middle">unmodified</text>
  <text x="78" y="123" font-size="10.5" fill="var(--dim)" text-anchor="middle">TCP or serial</text>
  <path d="M148 98 L 205 98" stroke="var(--accent)" stroke-width="2"/>
  <text x="176" y="90" font-size="10" fill="var(--faint)" text-anchor="middle">socket</text>
  <rect x="208" y="52" width="150" height="92" rx="10" fill="var(--card)" stroke="var(--rule)"/>
  <text x="283" y="78" font-size="12" fill="var(--ink)" text-anchor="middle">companion node</text>
  <text x="283" y="96" font-size="10.5" fill="var(--dim)" text-anchor="middle">real firmware</text>
  <text x="283" y="112" font-size="10.5" fill="var(--dim)" text-anchor="middle">its own process</text>
  <text x="283" y="130" font-size="10.5" fill="var(--dim)" text-anchor="middle">its own identity</text>
  <path d="M362 98 q 20 -22 40 0 q 20 22 40 0" stroke="var(--accent)" stroke-width="1.8" fill="none" opacity=".8"/>
  <text x="402" y="76" font-size="10" fill="var(--faint)" text-anchor="middle">radio</text>
  <circle cx="500" cy="72" r="10" fill="var(--accent)" opacity=".75"/>
  <circle cx="556" cy="98" r="10" fill="var(--accent)" opacity=".75"/>
  <circle cx="502" cy="126" r="10" fill="var(--accent)" opacity=".75"/>
  <circle cx="606" cy="70" r="10" fill="var(--accent)" opacity=".5"/>
  <circle cx="612" cy="124" r="10" fill="var(--accent)" opacity=".5"/>
  <circle cx="660" cy="96" r="10" fill="var(--accent)" opacity=".35"/>
  <path d="M510 78 L546 92 M548 106 L512 120 M566 92 L596 76 M566 104 L602 118 M622 76 L650 90 M622 118 L650 102"
        stroke="var(--accent)" stroke-width="1.1" opacity=".45"/>
  <text x="580" y="160" font-size="10.5" fill="var(--dim)" text-anchor="middle">fifty-five more nodes, real firmware on each</text>
  <text x="370" y="196" font-size="11.5" fill="var(--dim)" text-anchor="middle">Messages take real airtime, contend for the channel, and are relayed hop by hop.</text>
</svg>
<figcaption>The endpoint is one node's serial interface. Behind it is a whole
network whose behaviour, timing and failures come from the firmware rather than
from a mock.</figcaption>
</figure>

## Options

| flag | effect |
|---|---|
| `-fixture <path>` | a different network; the shipped ones are in `fixtures/` |
| `-node <name>` | expose a particular companion rather than the first |
| `-serial` | a virtual serial device instead of TCP, for clients that open a port |
| `-addr 0.0.0.0:4403` | listen on every interface, so a phone can connect |
| `-quiet` | print only the address, for scripting |

## From the window

Click a companion and open its **Connect** controls, or use **Connect**, **Connect
an app** and pick one. The node needs firmware running; press Play first.

![A companion's Connect controls: Bluetooth, Wi-Fi, USB and a serial port](images/v3-goal-app.png)

| choice | what it gives |
|---|---|
| Phone, over Bluetooth | advertised on this computer's own Bluetooth, described [below](#over-bluetooth) |
| Phone or computer, over Wi-Fi | a TCP port on this computer |
| Computer, plugged in over USB | a USB serial device, as a board on a cable |
| Computer, over a serial port | a virtual serial port, for desktop applications |

Each carries the firmware's own protocol byte for byte: the bytes a real device
sends. The verb is `bench.serve`; give it a `port` to keep the same TCP port
between runs, and `bench.drop` stops serving.

**USB on Linux** needs no package. **Plug it in** asks for an administrator's
password, as attaching any USB device does. On a computer that cannot attach
one, the panel says why and offers **Use a serial port instead**.

**One application at a time.** While an application holds a companion, its chat
in MeshBench is closed.

### Over Bluetooth

![A node's Connect controls: Phone, over Bluetooth, served as MSIM-RAK, advertised with no phone connected yet](images/phone-over-bluetooth.png)

**Phone, over Bluetooth** puts the node on this computer's own Bluetooth
adapter, so a phone app finds it in its device list the way it finds a radio,
and connects to it. It is for testing an app's own Bluetooth path against a
simulated mesh, on Linux, Windows and macOS alike; nothing extra is installed
and no dongle is needed.

1. Start the run, so the node is running.
2. For an emulated board running the Bluetooth companion build, connect the
   workbench to it first: see *A board's own Bluetooth* below. A node built
   for this computer, or a board running the USB build, needs nothing first.
3. Open the node's **Connect** controls and press **Phone, over Bluetooth**
   (`bench.serve` with `kind` `ble`). The button then says the name the phone
   sees, and **Connected now** says *advertised, no phone connected yet*.
4. On the phone, open the MeshCore app and pick that name from its list of
   devices. **Connected now** changes to *a phone is connected*.

The computer advertises MeshCore's companion service, with the UUIDs MeshCore
uses, and carries each frame between the phone and the node's companion: one
notification for each frame the node sends, one frame to the node for each
write. Which companion that is depends on the node:

| The node runs | The phone reaches |
|---|---|
| A build for this computer | MeshCore's serial companion, through the computer's Bluetooth |
| A board's USB companion build | the board's serial companion, through the computer's Bluetooth |
| A board's Bluetooth companion build, connected | the board's own Bluetooth serial service, over the workbench's link to the board, so MeshCore's own Bluetooth code answers |

The link between the phone and this computer is the computer's own: its
pairing, its range and its timing are not the board's.

**The name it is advertised under:**

| System | The phone sees |
|---|---|
| Linux | `MSIM-` and the node's name, or the `name` given |
| macOS | `MSIM-` and the node's name, or the `name` given |
| Windows | the computer's own Bluetooth name: Windows lets an app choose neither its name nor to stop offering a service, so the service stays offered until MeshBench quits, with nobody behind it between nodes |

**What it refuses:**

| It says | What happened |
|---|---|
| … companion is on its own Bluetooth, and the workbench is not connected to it: connect to it first … | the board runs a Bluetooth companion build, whose serial port carries only a console, so a phone would reach nothing; connect the workbench to the board with its PIN first |
| this computer's Bluetooth already carries …, and it carries one node at a time: stop serving that one first | one node is on the computer's Bluetooth at a time |
| this computer has no Bluetooth adapter: plug one in, or connect over Wi-Fi instead | Linux found none |
| this computer has no Bluetooth adapter that can advertise: connect over Wi-Fi instead | Linux found one that does not offer both a GATT server and advertising |
| this computer's Bluetooth is off: turn it on in the system's settings and try again, or connect over Wi-Fi instead | Linux: the adapter is switched off, or blocked by aeroplane mode |
| this computer's Bluetooth service (BlueZ) is not running: start the bluetooth service and try again, or connect over Wi-Fi instead | Linux: the `bluetooth` service is stopped |
| this computer's Bluetooth is off, or MeshBench has not been allowed to use it: System Settings › Privacy & Security › Bluetooth | macOS: Bluetooth is off, or the permission macOS asks for once was refused, for MeshBench or for the terminal that started it |
| this computer's Bluetooth is off or missing: turn it on in Windows' settings, under Bluetooth & devices, and try again, or connect over Wi-Fi instead | Windows: no adapter, or it is switched off |
| this computer's Bluetooth can connect to devices but cannot be found by a phone: a USB Bluetooth adapter may, or connect over Wi-Fi instead | Windows: the adapter cannot advertise |

On Windows, the first connection after Bluetooth has been switched on or
MeshBench has started can stall for half a minute. Trying again from the phone
connects.

:::ways
::gui
On the node's **Connect** controls, press **Phone, over Bluetooth**.
::socket
```json
{"id":1,"method":"bench.serve","params":{"node":"AngusOutlaw1","kind":"ble"}}
{"id":2,"method":"bench.serve","params":{"node":"AngusOutlaw1","kind":"ble","name":"Bench-1"}}
```
::python
```python
wb.call("bench.serve", {"node": "AngusOutlaw1", "kind": "ble"})
```
::go
```go
_, err := wb.Call(ctx, "bench.serve", map[string]any{"node": "AngusOutlaw1", "kind": "ble"})
```
:::

`name` sets the advertised name in place of the `MSIM-` default, except on
Windows.

**Dropping the endpoint ends it.** **Drop them** under **Connected now**
(`bench.drop`) stops the advertising, and the phone loses the device as it
would a radio switched off. Serving the node again in any other way replaces
the Bluetooth endpoint.

### A board's own Bluetooth

An emulated board whose build has Bluetooth offers it, and the workbench connects
to it as a phone would. This runs the firmware's own Bluetooth transport: the
board advertises, accepts the connection, checks the PIN, encrypts the link and
carries the companion protocol over its serial service. Nothing needs a
Bluetooth adapter, on any system, because the workbench plays the phone in
software.

| Board | Which builds have it |
|---|---|
| nRF52, such as the RAK4631 | every build: the radio is part of the chip, and a repeater advertises when it is told to start an update |
| ESP32, such as the Heltec V3 and the T-Beam | every build with a Bluetooth controller MeshBench recognises, whatever the build is called |

MeshCore's own is `companion_radio_ble`. A build that carries Bluetooth beside
USB under another name has it too: ZephCore's companions, which are built on
Zephyr rather than Arduino, are published as one `companion_radio`.

![Connect > Network: a board with Bluetooth, before connecting](images/network-bluetooth.png)

1. Put a board with Bluetooth on the bench, such as the RAK4631 or the
   Heltec V3, choose a companion build with Bluetooth for it, such as
   `companion_radio_ble`, and press Play.
2. Open **Connect > Network**, or the node's **Connect** controls. Each running
   board with Bluetooth has a card.
3. Press **Connect**. The card says **Connecting…**, then **Type the PIN it
   shows**.
4. Type the six-digit PIN on the board's screen and press **Pair**. The screen
   goes dark after a while; the board's button wakes it, and the PIN is there. The card says
   **Pairing…**, then **Connected over Bluetooth**.
5. Connect an app to the node from its **Connect** controls, over Wi-Fi (TCP), USB
   or a serial port. Its frames now travel over the Bluetooth link, so the app
   talks to the board's Bluetooth companion as a phone app does.

![Connect > Network: the same board, connected and paired](images/network-bluetooth-connected.png)

**Disconnect** ends the link the way a phone does, and the board starts
advertising again.

A board stands still while the run is paused, so a connection made then waits.
The card says the run is paused, with **Play** beside it.

![Connect > Network: a Heltec V3, its Bluetooth connected, its Wi-Fi off](images/network-bluetooth-esp32.png)

**How it pairs.** The workbench asks first for the older passkey pairing, which
MeshCore's builds use. A board that accepts only LE Secure Connections refuses
or hangs up; the workbench then connects again and pairs that way, with the same
PIN. The card stays on **Pairing…** throughout. ZephCore's companions are of the
second kind.

**Which PIN.** MeshCore draws one PIN each time the board starts and keeps it on
the screen, so it can be typed before pressing **Connect** as well as after.
Other firmware, mesh-rs among it, draws a new PIN for every pairing and shows it
only while it waits, about half a minute. **Connect** with the PIN field empty
works for both.

![A T-Deck running mesh-rs, showing its PIN, and the card waiting for it](images/bluetooth-pin-shown.png)

**A build with Bluetooth and no MeshCore companion** has a card with no PIN
field, which says there is nothing to connect to. The workbench knows a
companion by the serial service the board advertises. A Meshtastic build is one
of these: its Bluetooth runs, and carries a protocol of its own.

**A build whose Bluetooth MeshBench does not know** has a card that says
**Bluetooth out of reach**. Use the board's USB connection. If the board stops
soon after starting, this can be why: try a build without Bluetooth.

An ESP32 board has a Wi-Fi card under its Bluetooth one. The two are separate
radios, and a board can use both at once.

:::ways
::gui
**Connect > Network**: press **Connect**, type the PIN, press **Pair**.
::socket
```json
{"id":1,"method":"bluetooth.connect","params":{"node":"BLE Test","pin":"123456"}}
{"id":2,"method":"bluetooth.state","params":{}}
{"id":3,"method":"bluetooth.connect","params":{"node":"Deck","ask":true}}
{"id":4,"method":"bluetooth.pin","params":{"node":"Deck","pin":"482910"}}
{"id":5,"method":"bluetooth.disconnect","params":{"node":"BLE Test"}}
```
::python
```python
wb.call("bluetooth.connect", {"node": "BLE Test", "pin": "123456"})
```
::go
```go
_, err := wb.Call(ctx, "bluetooth.connect", map[string]any{"node": "BLE Test", "pin": "123456"})
```
:::

`bluetooth.state` lists every running board with Bluetooth, and for each its
`state`: `none` until the workbench connects, then `connecting`, `pairing`,
`pin` while the board shows its PIN and waits for it, `open`, `failed` or
`closed`, with the reason in `why` when it failed. `unknown` is a build whose
Bluetooth MeshBench does not know. `bluetooth.connect` with a `pin` pairs with
it; with `ask`, it waits for `bluetooth.pin`; with neither, it connects without
pairing, and a board that requires a pairing refuses its serial service.

**What it refuses, and why:**

- On an ESP32 board, a build published as a Bluetooth one
  (`companion_radio_ble`) whose controller the workbench cannot find is refused
  when the run starts, with `this build's Bluetooth controller is not one
  MeshBench knows: it was built on a framework MeshBench has no signatures
  for`. Espressif's controller is closed and is not run; the workbench plays it
  instead, and finds where the build calls it by signature. The signatures cover
  arduino-esp32 2.0.17, which MeshCore's ESP32 builds use, arduino-esp32 3.3 on
  ESP-IDF 5.5.5, which Meshtastic 2.8's use, and the Zephyr that ZephCore
  1.19.1 is built on, on both the ESP32-S3 and the ESP32, and the esp-radio that
  mesh-rs 0.9.5 is built on, on the ESP32-S3.
- `has no Bluetooth to connect to: it runs a build without it` for a node whose
  build has none.
- `is already connected, or connecting; bluetooth.disconnect it first` for a
  second connection to the same board.
- `the PIN is six digits` for anything else in the PIN field.
- `the board stopped waiting for its PIN - connect again` when the PIN was not
  typed in time.
- `is not waiting for a PIN; bluetooth.connect it with ask first` for a
  `bluetooth.pin` at any other moment.
- `wrong PIN - it does not match the one on the board's screen` when the board
  rejects the PIN during pairing. The card shows the reason and offers the PIN
  field again.
- `the board refused pairing because it was asked too often - wait a moment and
  connect again` after repeated wrong PINs, on a board that counts them.
- A board that stops or restarts ends its link as `failed`, with the link lost.

On an nRF52 board the link runs on the emulated radio's own timing, so it is
slower than a real one; a connection takes a few seconds. On an ESP32 board
the workbench is the board's Bluetooth controller, so there is no air at all.
Either way nothing leaves the machine: the emulator and the workbench meet on
a loopback port or a local socket.

### Updating a board over Bluetooth

An emulated nRF52 board takes an update over Bluetooth, as a real one does
from a phone's DFU app: a new application, or a new bootloader and SoftDevice.
The workbench plays the phone. It restarts the board into its bootloader's
update mode the way an application asks to be, through the retained register
the bootloader reads and a soft reset, so it works whatever the board is
running. It then connects to the update service the bootloader advertises and
sends each part of the package. The bootloader checks every part against its
init packet before it keeps it. This runs the board's own bootloader, so the
update is the same exchange a phone has with real hardware.

Both of the protocols nRF52 bootloaders speak are spoken:

- **Adafruit packages**, the legacy DFU of the Adafruit bootloader and its
  forks, which every maker's bootloader MeshBench fetches speaks. MeshCore's
  release `.zip` files are these, as are the packages adafruit-nrfutil makes.
- **Nordic Secure DFU**, of Nordic's Secure Bootloader, which checks a
  package's signature before it takes a byte of the image. Its packages are
  the signed ones `nrfutil` makes, with the key the bootloader was built
  with.

![A RAK4631 repeater part way through an update over Bluetooth](images/node-update-bluetooth.png)

1. Fetch the board's bootloader. In **Resources**, or on the node's
   **Connect** controls, press **Fetch the bootloader** (`resource.fetch` with
   `kind` `bootloader`). Each comes from its maker: the RAK4631's from RAK's
   repository, the Heltec T114's from Heltec's, and the one the Seeed XIAO
   nRF52840 and the SenseCAP Solar P1 share from Adafruit's releases. The
   Resources row shows its licence once it is fetched. These files are the
   whole factory image, so the board runs on the SoftDevice its maker ships
   with it. That matters for an update: the package names the SoftDevice it
   needs, and the bootloader refuses it on any other.
2. Start the node, or restart it if it was running. A board boots through
   its bootloader only once the bootloader is on this computer, and only
   under a build linked for the same SoftDevice: a bootloader and its
   SoftDevice are installed together, so no board runs one bootloader with
   another's SoftDevice. A build linked at `0x26000` needs s140 6.1.1 and one
   at `0x27000` s140 7.x. A build for another SoftDevice than the bootloader's
   boots on its own, as on a board whose firmware installed its own
   bootloader, and takes no update over Bluetooth. A build that brings its
   bootloader, as [mesh-rs's](firmware-library.html#mesh-rs) do, boots behind
   that one.
3. Download the update package for the build you want: the `.zip` MeshCore
   publishes beside each nRF52 release, such as
   `RAK_4631_repeater-v1.18.0-81dbae5.zip`, or a package for the protocol the
   board's bootloader speaks, which its Device controls name under **Takes
   updates**. A package that replaces the bootloader or SoftDevice is taken
   too: the bootloader copies it into place after a reset, which takes the
   emulated board a few minutes, and a package carrying an application as
   well sends it once the copy is done. One that carries none leaves the
   board with no firmware, and the card says to choose a build or send one.
4. On the node's **Connect** controls, press **Update over Bluetooth…** and choose
   the package. The card shows how much of the image the bootloader has
   confirmed, then **Updated over Bluetooth**.
5. Press **Reset** on the node's **Device** controls (`board.reset`), then type
   `ver` on its console to see the build it now runs. The bootloader starts
   the new build by jumping to it rather than by resetting the chip, as it
   does on the board, so the board's USB console stays quiet until a reset.
   A real RAK4631 behaves the same way: the old build leaves its USB port
   switched on, the bootloader does not touch it while updating over
   Bluetooth, and the new build finds the port already on and never
   reconnects it to the computer. A build flashed over USB starts its port
   because the bootloader switches it off first.

The board keeps the build it took over the air: a reset or a restart boots it
again, until the node is pinned to another build or wiped (`node.wipe`). The
node's storage lists it as **Whole flash**.

**Stop the update** ends the link. A board stopped part way keeps its old
build, because the bootloader marks the new one valid only once all of it is
checked.

:::ways
::gui
Under **Connect** on the node: **Update over Bluetooth…**.
::socket
```json
{"id":1,"method":"resource.fetch","params":{"name":"RAK_4631","kind":"bootloader"}}
{"id":2,"method":"bluetooth.update","params":{"node":"Rep","path":"/home/me/RAK_4631_repeater-v1.18.0-81dbae5.zip"}}
{"id":3,"method":"bluetooth.state","params":{"node":"Rep"}}
```
::python
```python
wb.node("Rep").device.update_over_bluetooth("/home/me/RAK_4631_repeater-v1.18.0-81dbae5.zip")
```
::go
```go
_, err := wb.Node("Rep").Device().UpdateOverBluetooth(ctx, "/home/me/RAK_4631_repeater-v1.18.0-81dbae5.zip")
```
:::

`bluetooth.state` says for each board whether it takes an update: `update` is
`ready` once it has booted through its bootloader, `bootloader` when the
bootloader can be fetched but the board booted without it, and `unknown` for
a board whose bootloader MeshBench does not fetch yet. During an update `sent`
and `total` are bytes of the image.

**What it refuses, and why:**

- `is not an nRF52 board, and only those update over Bluetooth: an ESP32
  board updates over Wi-Fi, from the web page start ota opens`.
- `booted without its bootloader, which is what takes an update over
  Bluetooth: fetch the RAK_4631 bootloader in Resources (resource.fetch), then
  restart the node`.
- `has no bootloader MeshBench can fetch for a ... yet`: the RAK4631, the
  Heltec T114, the Seeed XIAO nRF52840 and the SenseCAP Solar P1 have one.
  The Heltec T096 and Mesh Solar do not, because their maker publishes none;
  they boot straight into MeshCore.
- `cannot be put into its bootloader from the bench` for a board MeshBench
  cannot restart into update mode.
- `'s bootloader offers no update over the air that MeshBench speaks` for a
  bootloader that speaks neither protocol.
- `this is a Nordic Secure DFU package, and ...'s bootloader takes legacy DFU
  packages (adafruit-nrfutil's) only`, and `this is a legacy DFU package, and
  ...'s bootloader takes Nordic Secure DFU packages (signed, nrfutil's) only`,
  for a package made for the other protocol.
- `is not an update package` for a file that is not a `.zip` with a
  `manifest.json`, and `mixes legacy and Secure DFU init packets` for one
  that carries both.
- `is already connected over Bluetooth, or being updated` while another
  connection to the same board is up.
- A step the bootloader refuses ends the update as `failed`, with the step and
  the bootloader's reason, such as `the image's CRC does not match its init
  packet`.

The image travels at the emulated radio's pace, about a kilobyte a second of
this computer's time, so a 430 kB build takes six minutes or so, longer than
on a real board. The workbench asks for a receipt every eight packets, which
is as many as the transport of Nordic's SDK 11 bootloaders holds at once: the
Heltec T114's own bootloader spends ten milliseconds on its LED for every
packet, on the board as here, and a sender that lets more go between
receipts finds it out of room part way, answering `10 03 06`.

#### What the board holds beneath the application

A bootloader and SoftDevice that an update installs stay on the board, as
they do on copper: through resets and restarts, and when the node is pinned
to another build. The node's **Device** controls say what the board holds, under
**Beneath the application** (`node.bootloader`).

![Device > Beneath the application: Nordic's Secure Bootloader, installed by an update](images/node-bootloader-secure.png)

- **Bootloader**: the name the bootloader gives itself, or a fingerprint of
  its code when it gives none.
- **SoftDevice**: read from the SoftDevice's own record.
- **Came from**: **The maker's** for the board's own bootloader file, or
  **Installed by an update**.
- **Takes updates**: **Over Bluetooth, as Adafruit packages** or **Over
  Bluetooth, signed (Nordic Secure DFU)**: the package to make for it.

![Device > Beneath the application: the Heltec T114's own bootloader](images/node-bootloader-maker.png)

A build the node is pinned to starts behind whichever bootloader the board
holds. MeshBench lays the build in flash as a programmer would and records it
in the form that bootloader reads: an Adafruit bootloader's settings page, or
for Nordic's Secure Bootloader the record `nrfutil settings generate` writes
for a board programmed with a debugger. A build linked for another SoftDevice
than the one the board holds boots on its own, and the row says so.

To put the maker's bootloader back, press **Put the maker's back…**, then
**Put it back** (`node.bootloader_restore`). The node restarts as a board
reflashed with its factory image would, behind the maker's bootloader and
SoftDevice, and keeps what its firmware stored. A bootloader update leaves no
application behind it, on the board as here: the bootloader stages itself
where the application was, and a restart finds the board as the update left
it. Send the application again, or pin the node to another build, which
MeshBench lays in flash afresh. A wipe (`node.wipe`) clears the bootloader
too, back to the maker's.

An update that stops part way leaves the board the same: no firmware, waiting
in its bootloader, as a real one does. Its Device controls say *An update has
cleared the board's firmware and nothing has followed it*, and either way back
works. A node changed to another board starts on that board's own bootloader.

:::ways
::gui
Under **Device** on the node: **Beneath the application**.
::socket
```json
{"id":1,"method":"node.bootloader","params":{"node":"Rep"}}
{"id":2,"method":"node.bootloader_restore","params":{"node":"Rep"}}
```
:::

**What it refuses, and why:** both are refused where the node is not running
or is not an emulated nRF52 board.

### A board's own Wi-Fi

An emulated ESP32 board, such as the Heltec V3 or the T-Beam, has Wi-Fi of its
own, and the workbench reaches it as a phone or a laptop would. The board
finds a network inside the emulator: the workbench's access point, which
answers to whatever name the build looks for and reads the password out of
the board itself, from its build or from the settings typed at its console,
so nothing has to be typed into the workbench. Nothing is bridged onto this
computer's network and no adapter is created, on any system. What the board
offers is forwarded to a port on this computer instead.

![Connect > Network: a T-Beam running its own update page](images/network-wifi.png)

To open a repeater's update page:

1. Put an ESP32 board on the bench with a MeshCore repeater build, and press
   Play.
2. Type `start ota` in its console. The board starts its own network,
   `MeshCore-OTA`, and its update page on it.
3. Open **Connect > Network**, or the node's **Connect** controls. The board's card
   says **Running its own network, MeshCore-OTA**.
4. Press **Open web page**. The page opens in the browser on this computer, as
   it would on a phone joined to the board's network. It is the page whose
   address the board printed, or the board's first page where it printed none.

A Wi-Fi companion build (`companion_radio_wifi`) joins the workbench's network
by itself when it starts. Its card says **Joining**, then **Joined**, with the
address an app connects to, as it would a Wi-Fi companion on a home network.

:::ways
::gui
**Connect > Network**: press **Open web page**.
::socket
```json
{"id":1,"method":"wifi.state","params":{}}
```
::python
```python
node.device.wifi_state()
```
::go
```go
w, err := node.Device().WiFiState(ctx)
```
:::

`wifi.state` lists every running ESP32 board, and for each its `state`: `off`
until the board starts its Wi-Fi, `access_point` with `page` when it runs its
own network, `joining` and then `joined` with `companion` and `web` when it
joins the workbench's, or `refused` with the reason in `why`. `access` and
`this_computer` say whether the board can connect out, below.

### Letting a board reach your network

The workbench gives a board a network and nothing more. Off, the default, the
board is reached from this computer but nothing it connects to answers. Tick
**Let this board reach my network** on its card and the board's own
connections go out through this computer, as a phone's do on a hotspot: to
this computer itself, and to anything this computer reaches, your home network
and the internet included.

What the board does with that is set on the board, from its console, as on a
real one. The workbench knows nothing about brokers or servers.

![Connect > Network: an observer build joined, with access to this computer](images/network-wifi-access.png)

To send an MQTT observer's reports to a broker running on this computer:

1. Put a Heltec V3 on the bench with an observer build
   (`repeater_observer_mqtt`), and press Play.
2. Open **Connect > Network** and tick **Let this board reach my network**.
   The board restarts to take the change, and keeps its settings. The card
   now says **The board can connect to this computer at** an address such as
   `198.19.186.2`.
3. In the board's console, set its network and broker, using that address
   for the broker:

   ```
   set wifi.ssid benchnet
   set wifi.pwd benchpass123
   set mqtt.iata EDI
   set mqtt1.preset custom
   set mqtt1.server 198.19.186.2
   set mqtt1.port 1883
   ```

   Any name and password of 8 characters or more will do: the workbench's
   access point reads them back out of the board.
4. Type `reboot` in the console, as on a real board, or stop the board and
   start it again from its node's menu (`node.stop`, then `node.start`). It
   joins, sets its clock over the internet, and connects to the broker.

The address of this computer stays the same for that board from one run to
the next, so the broker setting keeps working. A broker that listens only on
`127.0.0.1` is reached too: from the board, this address is this computer's
own loopback. A broker elsewhere on your network or on the internet is set by
its own name or address instead.

:::ways
::gui
**Connect > Network**: tick **Let this board reach my network**.
::socket
```json
{"id":1,"method":"wifi.set","params":{"node":"Heltec V3","access":true}}
```
::python
```python
node.device.set_wifi_access(True)
```
::go
```go
restarted, err := node.Device().SetWiFiAccess(ctx, true)
```
:::

The setting is saved with the project, per board.

**What it refuses, and why:**

- **Open web page** opens only an address on this computer: anything else is
  refused with `is not a board's page on this computer`.
- A board whose build and settings hold no password the workbench's access
  point can find is refused as a real access point would refuse it, and the
  card says `the bench's access point found no password in this board's build
  or settings that the board's proof matches`.
- **Let this board reach my network** on a board that is not an emulated
  ESP32 is refused with `is not an emulated ESP32 board, so it has no Wi-Fi
  the workbench reaches`.
- Nothing on your network or the internet can connect in to the board, even
  with the box ticked: the way in is the forwarded ports on this computer
  only.

### How a board's Wi-Fi reaches this computer

A board's Wi-Fi is on two small private networks, both inside its own
emulator. Neither is on this computer's network: this computer gets no adapter
or address on them, your router and your other machines never see them, and a
real device at the same address is never disturbed.

| Network | Where it is numbered from | The board | The workbench |
|---|---|---|---|
| The board's own access point (`start ota`) | `192.168.4.0/24`, the firmware's own choice | `192.168.4.1` | `192.168.4.2` |
| The workbench's, which the board joins as a station | a `/24` drawn at random from `198.18.0.0/15` for each board, and kept for it | `.15` on it | `.2` on it, which is this computer |

`198.18.0.0/15` is set aside for testing network equipment (RFC 2544), so home
and office networks are not numbered from it. The draw skips any part of it a
network of this computer's own uses, so the board's network never hides an
address it might be told to reach.

Every board has its own pair. Two boards on the bench can both be
`192.168.4.1` at once, as two real boards running `start ota` are, and neither
sees the other's network.

The draw is kept beside the board's flash, so a board keeps its network from
one run to the next, as a router keeps a device's lease. It is drawn again
only if this computer has since joined a network that overlaps it.

Connections in to the board use three forwarded ports:

- the board's web page (port 80) on its own access point to a loopback port on
  this computer, the one **Open web page** opens and `wifi.state` reports as
  `page`;
- a Wi-Fi companion's port (5000) to another loopback port, the one an app
  connects to and `wifi.state` reports as `companion`;
- port 80 on the workbench's network to a third, `web` in `wifi.state`, for a
  build that serves a page while it is joined.

The ports are chosen when the board starts, from whatever this computer has
free, so they differ from run to run: read them from the card or from
`wifi.state` rather than writing them down.

Both listen on `127.0.0.1` only, so another machine on your network cannot
reach the board even when this one can.

The other way, from the board out, is closed until **Let this board reach my
network** is ticked. Closed, a connection the board itself opens goes nowhere:
the emulator's network is restricted, and only the forwarded ports carry
anything. Open, the emulator translates the board's connections onto this
computer's own, as a hotspot does, with no adapter and nothing to install on
any system: `.2` on the board's network is this computer, and every other
address is reached the way this computer reaches it. Your firewall may ask
the first time whether the emulator may make outgoing connections.

The emulator's network is fixed when it starts, which is why changing the
switch restarts a running board.

### Faults

**Connect**, **Fault injection** puts traffic into a companion's stream that
the application did not ask for: bytes of your choosing, or rubbish. The bytes
are a command and what follows it; the framing round them is added. The
firmware's answer appears under them.
[Break it, then go back](tutorial-break.html) goes through it.

![Connect, Fault injection](images/v3-faults.png)

To see how an application takes a lost device, stop serving the companion and
serve it again. An application that reconnects cleanly from that is one that
survives a phone going to sleep.

Radio faults belong to the radio model: move the node, lower its transmit
power, or place an emitter beside it.

## Testing against it in a pipeline

```
meshbench test -fixture fixtures/fixture-fife-strict.json \
  -endpoint tcp:AngusOutlaw1 -junit results.xml
```

Runs the network for a fixed time, holds the endpoint open for your test to
drive, checks the network's own assertions, writes JUnit and exits non-zero if
anything failed. Everything is native firmware, so the same seed gives the same
run and a failure is reproducible.

If your application is written in Go or Python, the
[clients](scripting.html) give the same thing without leaving the test: a
headless session the test owns, a clock it advances, and `bench.serve` to
expose a companion endpoint to dial.
[Testing your own code](testing.html) covers both arrangements.

## What differs from hardware

The protocol on the wire is identical: this is the firmware's own serial code
producing the bytes. What differs is the radio underneath it, which is a model.
Links are cleaner than reality because there is no multipath, no body loss and
no interference from outside the network, so treat delivery as an estimate.

Nothing about the timing is scaled down: a message that takes two seconds to
cross four hops here takes about two seconds on hardware, because airtime is
computed the way the firmware computes it.

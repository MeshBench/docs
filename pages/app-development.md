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

## The Companion bench, in the application

The **Companion bench** panel, in the App view, does the same thing with a
button, and adds what a terminal cannot: the protocol decoded in both
directions, whether a client is attached, and faults on demand.

![The App view: the Companion bench beside the live event counters and a node's console](images/view-app.png)

**One click for both.** `give me a mesh and an endpoint` starts firmware on
every node if it is not already running, then serves the first companion over
TCP and prints the address. Firmware starts a process per node, so on a large
fixture it takes a few seconds and the button says so rather than handing over
a port that answers nothing.

**Three transports, per companion.** `TCP` for a client that speaks sockets,
`serial` for the many that only know how to open a port, and `serve BLE` for a
phone app that finds its radio over Bluetooth, described
[below](#over-bluetooth). TCP and serial carry the firmware's own serial
protocol byte for byte - this is not a mock, it is the
same bytes the real device sends. The address gets a `copy` button beside it,
because it is going into somebody else's configuration file and retyping a port
from a screen is how a digit gets lost.

![The Companion bench: transports, the companion table, and the fault buttons](images/companion-bench.png)

The `client` column says whether anything is attached. A port that is listening
and a port that has a client are different situations, and the difference
matters when an application appears to be doing nothing.

### Over Bluetooth

`serve BLE` advertises the companion on this machine's Bluetooth adapter, so a
phone app finds it in its device list the way it finds a radio, under the name
`MSIM-` followed by the node's name. It is for testing an app's own Bluetooth
path against a simulated mesh.

**The node runs its USB build behind a Bluetooth front.** The workbench serves
the node over TCP and starts a small BLE peripheral against that port. The
peripheral registers MeshCore's companion service (the Nordic UART Service
UUIDs MeshCore uses) with BlueZ, turns each frame the node sends into one
notification, and turns each write into a frame for the node. So this tests a
client against a simulated mesh, not MeshCore's own BLE transport, which is
never run. A client should negotiate an MTU large enough for a whole frame:
BlueZ cuts a notification longer than the MTU.

**What it needs:**

- **Linux with BlueZ.** On any other system it is refused with
  `serving over BLE needs BlueZ, which is Linux only`.
- **`python3` on `PATH`**, or it is refused with `serving over BLE runs a
  Python peripheral, and python3 is not on PATH`. The peripheral is a Python
  script carried inside the binary.
- **The Python D-Bus and GLib bindings**, `dbus` (dbus-python) and `gi`
  (PyGObject): on Debian and Ubuntu, `python3-dbus` and `python3-gi`.
- **A Bluetooth adapter BlueZ can advertise on.** If the service and its
  advertisement are not registered within 15 seconds, or the peripheral exits
  first, serving fails with `the BLE peripheral did not come up:` and the last
  line it printed.

While it is served, the endpoint's kind is `ble` and its address is the
advertised name.

:::ways
::gui
Select the companion node, then press **serve BLE** in the Companion bench,
beside **serve TCP** and **serve serial**.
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

`name` sets the advertised name in place of the `MSIM-` default.

**Dropping the endpoint ends it.** The peripheral exits when the node's port
closes, so **drop clients** in the Companion bench (`bench.drop`) also stops
the advertising, and the phone loses the device as it would a radio switched off.
Serving the node again in any transport replaces the BLE endpoint.

### A board's own Bluetooth

An emulated board running MeshCore's Bluetooth companion build
(`companion_radio_ble`) has Bluetooth of its own, on the nRF52 boards such as
the RAK4631 and the ESP32 ones such as the Heltec V3 and the T-Beam, and the workbench connects
to it as a phone would. Unlike `serve BLE`, which puts a Bluetooth front on a
USB build, this runs MeshCore's own Bluetooth transport: the board advertises,
accepts the connection, checks the PIN, encrypts the link and carries the
companion protocol over its serial service. Nothing needs a Bluetooth adapter,
on any system, because the workbench plays the phone in software.

![Connect > Network: a board with Bluetooth, before connecting](images/network-bluetooth.png)

1. Put a board with Bluetooth on the bench, such as the RAK4631 or the
   Heltec V3, choose the `companion_radio_ble` build for it, and press Play.
2. Open **Connect > Network**, or the node's **Connect** tab. Each running
   board with Bluetooth has a card.
3. Type the six-digit PIN the board shows on its screen and press **Connect**.
   The screen goes dark after a while; the board's button wakes it. The card
   says **Connecting…**, then **Pairing…**, then **Connected over Bluetooth**.
4. Connect an app to the node from its **Connect** tab, over Wi-Fi (TCP), USB
   or a serial port. Its frames now travel over the Bluetooth link, so the app
   talks to MeshCore's Bluetooth companion exactly as a phone app does.

![Connect > Network: the same board, connected and paired](images/network-bluetooth-connected.png)

**Disconnect** ends the link the way a phone does, and the board starts
advertising again.

![Connect > Network: a Heltec V3, its Bluetooth connected, its Wi-Fi off](images/network-bluetooth-esp32.png)

An ESP32 board has a Wi-Fi card under its Bluetooth one. The two are separate
radios, and a board can use both at once.

:::ways
::gui
**Connect > Network**: type the PIN, press **Connect**.
::socket
```json
{"id":1,"method":"bluetooth.connect","params":{"node":"BLE Test","pin":"123456"}}
{"id":2,"method":"bluetooth.state","params":{}}
{"id":3,"method":"bluetooth.disconnect","params":{"node":"BLE Test"}}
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
`open`, `failed` or `closed`, with the reason in `why` when it failed.

**What it refuses, and why:**

- On an ESP32 board, a build whose Bluetooth controller the workbench cannot
  find is refused when the run starts, with `this build's Bluetooth controller
  is not one MeshBench knows: it was built on a framework MeshBench has no
  signatures for`. Espressif's controller is closed and is not run; the
  workbench plays it instead, and finds where the build calls it by
  signature. The signatures cover arduino-esp32 2.0.17, which MeshCore's ESP32
  builds use.
- `has no Bluetooth to connect to: it runs a build without it` for a node whose
  build has none.
- `is already connected, or connecting; bluetooth.disconnect it first` for a
  second connection to the same board.
- `the PIN is six digits` for anything else in the PIN field.
- `wrong PIN - it does not match the one on the board's screen` when the board
  rejects the PIN during pairing. The card shows the reason and offers the PIN
  field again.
- A board that stops or restarts ends its link as `failed`, with the link lost.

On an nRF52 board the link runs on the emulated radio's own timing, so it is
slower than a real one; a connection takes a few seconds. On an ESP32 board
the workbench is the board's Bluetooth controller, so there is no air at all.
Either way nothing leaves the machine: the emulator and the workbench meet on
a loopback port or a local socket.

### A board's own Wi-Fi

An emulated ESP32 board, such as the Heltec V3 or the T-Beam, has Wi-Fi of its
own, and the workbench reaches it as a phone or a laptop would. The board
finds a network inside the emulator: the workbench's access point, which
answers to whatever name the build looks for and reads the build's password
out of the image, so nothing has to be typed in. Nothing is bridged onto this
computer's network and no adapter is created, on any system. What the board
offers is forwarded to a port on this computer instead.

![Connect > Network: a T-Beam running its own update page](images/network-wifi.png)

To open a repeater's update page:

1. Put an ESP32 board on the bench with a MeshCore repeater build, and press
   Play.
2. Type `start ota` in its console. The board starts its own network,
   `MeshCore-OTA`, and its update page on it.
3. Open **Connect > Network**, or the node's **Connect** tab. The board's card
   says **Running its own network, MeshCore-OTA**.
4. Press **Open web page**. The page opens in the browser on this computer, as
   it would on a phone joined to the board's network.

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
own network, `joining` and then `joined` with `companion` when it joins the
workbench's, or `refused` with the reason in `why`.

**What it refuses, and why:**

- **Open web page** opens only an address on this computer: anything else is
  refused with `is not a board's page on this computer`.
- A board whose build has no password the workbench's access point can find
  is refused as a real access point would refuse it, and the card says
  `the bench's access point found no password in this build that the board's
  proof matches`.

### How a board's Wi-Fi reaches this computer

A board's Wi-Fi is on two small private networks, both inside its own
emulator. Neither is on this computer's network: this computer gets no adapter
or address on them, your router and your other machines never see them, and a
real device at the same address is never disturbed.

| Network | Where it is numbered from | The board | The workbench |
|---|---|---|---|
| The board's own access point (`start ota`) | `192.168.4.0/24`, the firmware's own choice | `192.168.4.1` | `192.168.4.2` |
| The workbench's, which the board joins as a station | a `/24` drawn at random from `198.18.0.0/15` each time the board starts | `.15` on it | `.2` on it |

`198.18.0.0/15` is set aside for testing network equipment (RFC 2544), so home
and office networks are not numbered from it. The draw skips any part of it a
network of this computer's own uses, so the board's network never hides an
address it might be told to reach.

Every board has its own pair. Two boards on the bench can both be
`192.168.4.1` at once, as two real boards running `start ota` are, and neither
sees the other's network.

Connections go one way, from this computer in to the board, through two
forwarded ports:

- the board's web page (port 80) to a loopback port on this computer, the one
  **Open web page** opens and `wifi.state` reports as `page`;
- a Wi-Fi companion's port (5000) to another loopback port, the one an app
  connects to and `wifi.state` reports as `companion`.

Both ports are chosen when the board starts, from whatever this computer has
free, so they differ from run to run: read them from the card or from
`wifi.state` rather than writing them down.

Both listen on `127.0.0.1` only, so another machine on your network cannot
reach the board even when this one can.

The other way, from the board out, is closed. A connection the board itself
opens, to this computer, to another machine on your network or to the
internet, goes nowhere: the emulator's network is restricted, and only the two
forwarded ports carry anything.

**A Wi-Fi observer is the case this affects.** An observer build that joins
Wi-Fi and then connects out to an MQTT broker, to report what it hears, joins
the workbench's network as a companion does: its card says **Joined**. Its
connection to the broker is the part that goes nowhere, whether the broker is
on this computer or on the internet, so the broker hears nothing from it. To
watch what an emulated node hears, use the workbench's own capture and
observer tools instead; they read the simulated air directly, with no Wi-Fi in
between.

### Faults

**Drop every client connection** takes the listener away with the connection, so
the device disappears the way an unplugged cable does - "the device was
unplugged", not "the link glitched". An application that reconnects cleanly from
that is one that survives a phone going to sleep. Serving again is one click.

**Inject a stray frame** puts traffic into the stream that the client did not
ask for and cannot parse, while it is busy with something else.

**Two faults and not a page of them**, because two are what the workbench can
actually cause today. A button that pretends to inject a fault it cannot is
worse than an absent one. Radio-level faults belong to the RF model: move the
node, drop its transmit power, or place an emitter beside it and watch what
happens to the link.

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
no interference from outside the network, so treat delivery as a best case.

Nothing about the timing is scaled down: a message that takes two seconds to
cross four hops here takes about two seconds on hardware, because airtime is
computed the way the firmware computes it.

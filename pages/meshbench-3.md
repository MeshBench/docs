# MeshBench 3

MeshBench 3 is the workbench in a single window. It starts from a goal rather
than from a panel, keeps every control beside the map, and asks before it
downloads anything a run needs.

![The start screen: six goals, the shipped networks, and the bench behind them](images/v3-start.png)

## Guided and Full

**Guided** opens on the start screen: pick a goal and it walks you through it,
or type what you want into the search box. **Full** shows every control,
grouped by mode: Build, Run, Explain, Compare and Connect. The switch is at the
top left, and System, Interface chooses which one the window opens in.

Every control runs a verb, and the verb is named beside it. A script reaches
the same thing over the control socket.

## Field and Breadboard

A **Field** is a network on a map: real places, terrain, and links worked out
from both. A **Breadboard** is a few nodes on a bench with no map, each pair
of nodes joined by a link whose loss you set. New bench offers both, and up to
four Fields can be open at once, each in its own tab.

## Running a node on a real board

On a Breadboard, a node runs either on this computer, as MeshCore built for
it, or on a real board, emulated: the published image for that board, with its
own screen, buttons and LEDs. Choose the board in the node's Overview tab,
under Runs on, or drag a device from Devices onto the bench.

Two emulated boards run at a time. A third moves the earliest of the others
back to this computer and says so, because each board is a whole emulator
running at about real time.

The build it runs is the newest one already on this computer for that board
and role; with none, the newest official release, which is offered as a
download. A board with no published build for the role is refused, and the
node stays on this computer. The verb is `firmware.pick`.

## Boards in step

**Boards in step**, in the top bar, holds every emulated nRF52 board to the
run's clock: the board's processor runs one millisecond of its own time for
each millisecond of the run, and waits when it is ahead. Its timing and its
measured power are then the run's, at whatever speed the slowest board
manages. **Boards free running** lets each board run on this computer's clock
instead: quicker, but a busy computer holds the boards back against the
radio, and their timing and power cannot be trusted. A board changes when it
next starts. The verb is `emu.lockstep`.

## Instruments on the Breadboard

![A Breadboard with a battery, an airtime meter, a data recorder, a traffic generator and a signal scope wired up](images/v3-instruments.png)

Instruments sit on the bench beside the nodes and are wired to one by a
jumper. Drag one from Instruments onto the bench near a node, or right-click a
node and choose one. Drag a jumper's socket to another node to move it, or off
into space to unplug it. Every figure an instrument shows is the session's,
the same one a script reads.

| Instrument | Shows | Verb |
|---|---|---|
| Battery | Charge, voltage, mAh used and time left. Its settings choose the chemistry, the cells fitted and their capacity | `node.power` |
| Solar panel | Watts from a real day of sun at a place, by its tilt and facing | `node.power` |
| USB | An adapter, a power bank or a computer; a node on USB never goes flat | `node.power` |
| Current meter | What the node drew over its last ten seconds | `node.channels` |
| Airtime | The share of the run spent transmitting, against the 10% limit | `node.channels` |
| Signal scope | The signal-to-noise ratio of each of the last frames the node heard. A frame it did not decode is red; hovering over a bar says who sent it and why it was lost | `node.heard` |
| Data recorder | Any of the node's channels over time; see below | `node.channels` |
| Traffic generator | Flies a recorded day of frames into the repeaters wired to it, between two times of day. The card draws the day's frames by hour and the three commonest packet types | `replay.frames`, `replay.status` |

A traffic generator needs a recorded day: a CSV with `timestamp` and
`raw_packet` columns. A file with no frames in the chosen window is refused.

### Going flat

A node on a battery with nothing left goes off the air, as the real board
would: its firmware stops, the battery card reads **flat, firmware off** and
the status line says the power ran out. It starts again once the pack is back
to 20%, from the sun or USB, so a node at the cut-off does not flicker on and
off. A node with no battery comes back as soon as it has power. This follows
the run's own clock, so a script sees the same: `node.power` answers `flat`,
and `off_flat` while a node is down for that reason.

## The data recorder

![The data recorder: a relay's current by part, stacked, with every channel the node publishes listed on the left](images/v3-recorder.png)

The recorder charts any reading a node publishes, over the run's time.

1. Right-click a node and choose **Record its data**, or wire a recorder to it.
   Wire it to more nodes to record them side by side.
2. Click the recorder. Its window fills the bench.
3. Tick the channels to chart, or choose a set from **Start from**: Current,
   Power breakdown, Battery and solar, Traffic, Why packets were lost,
   Processor and radio, or Memory and storage.
4. Press Play. The recorder takes a reading each second of the window while
   the run plays. **Last 10 min** sets how much is shown; **Pause** stops
   recording, and **Clear** starts again.
5. **Save PNG** writes the chart with its title and key. **Save CSV** writes
   every reading.

Channels of the same unit share a chart. With **Stack** ticked, a node's
current is drawn as the parts it is made of: transmitting, receiving, the radio
idle, the processor running and asleep, and the board itself. Each part keeps
its colour on every node. A figure marked **≈** is an estimate.

What a node publishes:

- **Power:** current now and on average, per day, milliwatts and the energy
  and charge used since the run began, split by part.
- **Battery and solar:** charge, voltage, current in or out, used, charged and
  time left; panel watts and milliamps, sun height and what the panel charged.
- **Traffic:** packets sent and heard, rates per minute, airtime, and how many
  receptions reached a node for the first time or again.
- **Reception:** frames decoded and lost, the last SNR, and losses by cause:
  collision, interference, transmitting at the time, already receiving
  another, too weak, or other.
- **Firmware:** its state, how it drives the radio (interrupt reads, busy
  waits), the radio's power, frequency, spreading factor, bandwidth, coding
  rate and gain, and its clock against the run's.

A node on this computer is priced from its airtime against datasheet figures,
marked ≈. An emulated board is measured instead: its radio's time in each
state and the instructions its processor executed, priced from the
manufacturers' datasheets. It also publishes **CPU busy** and **CPU asleep**,
instructions per second, the radio's share of time receiving, transmitting,
checking the channel, in standby and asleep, its wakes, its regulator, and
**RAM used**: the data RAM the firmware has written since boot, a high-water
mark, so memory it later freed stays counted.

An emulated board also publishes how full its persistent stores are: the
filesystem in its flash, a separate flash chip where the board has one, the
ESP32's settings store, and the card in its slot. Each is read from the copy
the emulator keeps, in kB and as a share of its size. SPIFFS, on an ESP32, is
counted by the pages it holds live; the others by the blocks written, so a
deleted file keeps its blocks until the filesystem reuses them.

The verb is `node.channels`, which answers every channel with its label, unit
and value now.

## When something has not been downloaded

A run can need things that are fetched once and kept: a build for this
computer, a board's published image, the emulator a board runs in, and for an
nRF52 board, the Nordic SoftDevice its image is built on top of.

![The notice when a board's image is not on this computer yet](images/v3-needs.png)

Before anything is fetched, a notice names what is missing, its size where
that is known, and which nodes wait on it:

1. Press Play, or choose a board for a node.
2. If something is missing, the notice lists it. **Download** (or **Download
   and play**) fetches it, then carries on. **Not now** changes nothing: a node
   whose board image was declined stays on this computer.
3. Each piece shows how far it has got: *Finding it in the release…* while
   MeshBench looks the file up on GitHub, then a bar in kB once its size is
   known.
4. A piece that is only known once another lands, such as the SoftDevice under
   a fresh nRF52 image, joins the list and is fetched too.

![A board image downloading, 640 kB of 1.2 MB](images/v3-needs-progress.png)

If a download fails, its row says why in plain words and the notice offers
**Try again**. The reasons it gives:

| It says | What happened |
|---|---|
| the connection dropped part-way through | the file stopped arriving; trying again usually works |
| GitHub did not answer in time | the connection is slow or down |
| this computer could not reach GitHub | no network, or GitHub's address could not be looked up |
| GitHub's API allowance for this address is used up | sixty unsigned requests an hour; set `GITHUB_TOKEN` to raise it |

The **Download** buttons in System › Firmware, in the firmware chip's list and
under a Breadboard node's board show the same bar and the same reasons.

**Stop waiting** closes the notice and leaves the downloads running; they are
listed in Events and jobs. The verb behind the notice is `run.needs`, which
answers each missing piece with the verb that fetches it.

## The board's own screen

![An emulated Heltec V3 on a Breadboard, its display live in the Device tab](images/v3-device.png)

Open an emulated node's Device tab while it is running. **Its screen** shows
the display as the firmware draws it, read from the board's framebuffer a few
times a second. **Hold this frame** stops following it; **Save a copy** writes
the frame to a PNG. A node built for this computer has no screen, and the tab
says so.

The screen is read only while the tab is open and the window is showing.
The verb is `board.screenshot`.

## Help and the manual

![System, Help: the keys, what a run assumes, and the manual kept on this computer](images/v3-help.png)

System, Help lists the keys and what every run assumes. **Keep a copy on this
computer** fetches this manual, about 11 MB, so Help opens it with no network.
**Update the copy** fetches it again; the old copy stays readable until the new
one is whole.

## Licences

![System, Licences: what MeshBench carries and downloads, and the terms of each](images/v3-licences.png)

System, Licences lists what MeshBench carries and what it downloads at run
time, grouped, with each licence's text behind a click. The search box filters
by project or licence. The list is built into the application, so it needs no
network.

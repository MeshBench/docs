# Emulating a board

Emulation runs the **published firmware image** - the same file that is flashed
onto hardware - on a model of the chip it was built for, against MeshBench's
radio channel.

It answers a question the native path cannot: does this release come up on this
board, configure itself, and put a correctly formed packet on the air.

<figure>
<svg viewBox="0 0 760 300" role="img" aria-label="Where the emulation boundary sits">
  <defs>
    <linearGradient id="chip" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="var(--warn)" stop-opacity=".18"/>
      <stop offset="1" stop-color="var(--warn)" stop-opacity=".05"/>
    </linearGradient>
    <marker id="fa" markerWidth="9" markerHeight="7" refX="8" refY="3.5" orient="auto">
      <path d="M0 0 L9 3.5 L0 7 z" fill="var(--faint)"/></marker>
  </defs>

  <rect x="24" y="34" width="300" height="216" rx="12" fill="url(#chip)" stroke="var(--warn)" stroke-opacity=".55"/>
  <text x="174" y="24" font-size="12" fill="var(--dim)" text-anchor="middle">emulated microcontroller</text>
  <rect x="48" y="52" width="252" height="34" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="174" y="74" font-size="12" fill="var(--ink)" text-anchor="middle">MeshCore application</text>
  <rect x="48" y="94" width="252" height="34" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="174" y="116" font-size="12" fill="var(--ink)" text-anchor="middle">RadioLib SX126x driver</text>
  <rect x="48" y="136" width="252" height="34" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="174" y="158" font-size="12" fill="var(--ink)" text-anchor="middle">SPI peripheral, EasyDMA</text>
  <rect x="48" y="178" width="120" height="30" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="108" y="198" font-size="11" fill="var(--ink)" text-anchor="middle">GPIO: NSS</text>
  <rect x="180" y="178" width="120" height="30" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="240" y="198" font-size="11" fill="var(--ink)" text-anchor="middle">GPIO: DIO1</text>
  <text x="174" y="232" font-size="11" fill="var(--dim)" text-anchor="middle">QEMU for Xtensa, Renode for Cortex-M4</text>

  <path d="M328 150 L 392 150" stroke="var(--faint)" stroke-width="2" marker-end="url(#fa)"/>
  <path d="M392 175 L 328 175" stroke="var(--faint)" stroke-width="2" marker-end="url(#fa)"/>
  <text x="360" y="142" font-size="10.5" fill="var(--faint)" text-anchor="middle">commands</text>
  <text x="360" y="196" font-size="10.5" fill="var(--faint)" text-anchor="middle">IRQ</text>

  <rect x="396" y="96" width="150" height="92" rx="10" fill="var(--card)" stroke="var(--accent)"/>
  <text x="471" y="126" font-size="12.5" fill="var(--ink)" text-anchor="middle" font-weight="600">SX1262 model</text>
  <text x="471" y="146" font-size="10.5" fill="var(--dim)" text-anchor="middle">registers, opcodes,</text>
  <text x="471" y="162" font-size="10.5" fill="var(--dim)" text-anchor="middle">busy and IRQ lines</text>
  <text x="471" y="180" font-size="10.5" fill="var(--dim)" text-anchor="middle">out of process</text>

  <path d="M550 142 L 606 142" stroke="var(--accent)" stroke-width="2" marker-end="url(#fa)"/>
  <rect x="610" y="96" width="126" height="92" rx="10" fill="var(--card)" stroke="var(--rule)"/>
  <text x="673" y="126" font-size="12" fill="var(--ink)" text-anchor="middle">the channel</text>
  <text x="673" y="146" font-size="10.5" fill="var(--dim)" text-anchor="middle">waveforms, delay,</text>
  <text x="673" y="162" font-size="10.5" fill="var(--dim)" text-anchor="middle">terrain, noise</text>
  <text x="673" y="180" font-size="10.5" fill="var(--dim)" text-anchor="middle">every other node</text>

  <text x="380" y="278" font-size="11.5" fill="var(--dim)" text-anchor="middle">The boundary is the SPI bus, which is where a real SX1262 sits. Nothing above it is modified.</text>
</svg>
<figcaption>The firmware, its radio driver and the chip's register interface are
all unchanged. The substitution happens at the bus, so the image under test is
the image that ships.</figcaption>
</figure>

## Why the boundary is the SPI bus

MeshCore reaches its radio through SPI: command opcodes, register reads and
writes, a busy line and an interrupt line. Modelling the chip at that boundary
means the firmware above it needs no modification, and what gets verified is the
binary people flash rather than a re-implementation of what it should do.

## The chip model

`virtual-sx1262` presents the SX1262 interface and turns transmit commands into
waveforms for the channel. It is a library rather than a process of its own,
and is shared by all three ways of running firmware:

| firmware | where the chip model runs |
|---|---|
| native build | inside the node's program |
| QEMU | inside the emulator, loaded by its SX1262 device |
| Renode | inside the emulator, loaded by its SX1262 peripheral |

Each byte the firmware clocks reaches the chip without leaving the process. The
one connection each node keeps is to the radio channel, which carries what the
chip transmits and hears.

One model rather than three means the radio behaves the same whichever way a
node is run.

## ESP32, under QEMU

The Xtensa path uses QEMU with an SX1262 device attached to the SPI controller.
Two build requirements:

- **The SX1262 device must be present in the tree being built.** A build without
  it produces a QEMU that starts normally and reports no chip.
- **`--enable-gcrypt` is required**, or the `esp32` machine will not instantiate.

## nRF52, under Renode

The Cortex-M4 path models more of the chip, because more of it is touched before
the radio is reached.

### SPIM3 and EasyDMA

The nRF52840 has four SPI master instances; MeshCore's builds drive the radio
from **SPIM3 at `0x4002F000`**. It is identifiable from its register offsets: `0x118` is
`EVENTS_END`, `0x304` and `0x308` are `INTENSET` and `INTENCLR`.

SPIM has no byte-at-a-time data register. The firmware writes a buffer pointer
and a length into `TXD.PTR` and `TXD.MAXCNT`, the same for `RXD`, and triggers
`TASKS_START`. The peripheral model reads the transmit buffer out of guest
memory, runs the transaction, writes the reply into the receive buffer and
raises `EVENTS_END`. A model that does not implement EasyDMA transfers no bytes,
and the firmware waits indefinitely for a reply.

### Chip select is a GPIO

An SX1262 transaction is delimited by NSS going low and then high. Renode's SPI
infrastructure does not signal the end of a transaction to the peripheral, so
NSS is wired as what it physically is: a GPIO pin. On the RAK4631 that is
`gpio1` pin 10, with the DIO1 interrupt on `gpio1` pin 15.

These pin assignments are a property of the board and are recorded per board
rather than per emulator.

### Devices are wired by pin

Which SPI controller drives the radio is the firmware's choice; which pins the
radio is soldered to is the board's. Two firmwares for one board can drive the
same SX1262 from different controllers: on the Heltec T114, MeshCore uses SPIM3
and other firmware SPIM2, on the same pins.

So each SPI device is attached by the pin its clock line is soldered to, from
the board profile (`RadioSCK`, `PanelSCK`), and every controller carries a port
that follows its own `PSEL.SCK`. When a firmware points a controller at a pin,
that controller reaches the device on it, and the emulator log says so:

    spi2.secondport: SCK on pin 19: the device wired there now answers this controller

Until a controller is pointed anywhere, it reaches the device the board's own
firmware drives from it. A board profile without the pins keeps one device per
controller, as the board's own firmware uses them.

### SEVONPEND

Published nRF52 firmware sets **SEVONPEND** and executes `WFE`, which requires
the core to wake when an interrupt becomes pending whether or not it is enabled
to fire. The emulator's CPU core must implement that distinction, and the wake
path has three parts: the pending-interrupt query, the binding that exposes it
to the core, and the call that wakes the sleeping thread. Without all three the
firmware sleeps and the node is silent while appearing healthy.

### Flash that survives a restart

An nRF52 board keeps what its firmware stores from one start to the next, as a
flashed board does. A preference set over the console, such as `set af 7`,
reads back the same after `node.stop` and `node.start`. Two things make that
work.

**The factory registers give the flash's geometry**: 256 pages of 4 kB, in
`CODEPAGESIZE` and `CODESIZE`. The SoftDevice checks every erase and write
against them, and with both reading zero it refuses every flash operation with
`NRF_ERROR_FORBIDDEN`, so the filesystem never formats and nothing the firmware
saves is written.

**The flash above the application is kept outside the emulator.** Renode
builds flash from the image at every start, so whenever the flash controller
returns to read-only after a write or an erase, every page from the end of the
application to the bootloader at `0xF4000` is written to the node's own
directory, and loaded back over the image at the next start. That covers the
Adafruit core's InternalFS (28 kB at `0xED000`), where MeshCore keeps its
files, and a store any other firmware keeps lower down. Flash below the end of
the application is rebuilt from the image.

The kept file is named for a hash of the image, so a different build starts with
empty storage, as reflashing a board does. `wipe every node's memory` in the
[firmware library](firmware-library.html) deletes it with the rest of each
node's stored state.

### Peripherals touched during boot

| peripheral | why the firmware needs it |
|---|---|
| `TEMP` | temperature read at start-up |
| `CLOCK` | HFCLK and LFCLK start, waited on before anything proceeds |
| `SAADC` | battery voltage |
| `TWIM` | I2C, for displays and sensors on some boards |
| `RTC1` | the four compare channels and the overflow event, which a timer driver counting RTC periods depends on |
| `GPIO` `LATCH`, `DETECTMODE` | which pin raised GPIOTE's `PORT` event, for a firmware that waits on a pin that way |
| `USBD` `SHORTS` | the end of a control transfer, for a USB stack that ends one through the shortcut |
| SX1262 over SPIM | the radio |

### The CryptoCell

From MeshCore v1.17, nRF52 builds hash, MAC and encrypt on the CC310. The
CryptoCell model covers its public-key unit, for verifying signatures, and its
hash and AES engines with the DMA that feeds them: SHA-1, SHA-224 and SHA-256,
and AES in ECB, CBC and CTR modes. A repeater on v1.17 or later boots and
relays without the hash and AES engines, but hangs on the first login, which
decrypts and checks a MAC.

The random number generator is modelled, and `CLK_STATUS` reports the engines
whose clocks are enabled.

A modular public-key operation reads its operands at the operation's own
length plus the engine's 64 extra bits, and never past the register they are
in. That is the width Arm's driver gives the engine. The length of the
following entry in the size table plays no part, so a firmware that leaves
that entry unset gets the same answer as one that sets it.

To check the model against a known answer, set `MESHBENCH_CC_TRACE` to a file
path. Each operation is then written as one line: the path it took, the AES
control word and key, the bytes in and out, and the hash state after. The file
holds key material, so use it for checking and leave it off for normal runs.

### External flash

Boards with QSPI flash declare the chip: its part, size, JEDEC ID and pins.
MeshBench models the nRF52840's QSPI controller and a NOR flash chip behind it.

An OTA build writes the staged update through the controller. Stage0 copies it
into internal flash at the next boot by driving the same pins directly, so the
chip also answers on those pins. Both paths reach one chip, which survives a
reset and is kept between runs of the same build. A different build starts
with blank flash, as a reflashed board would.

The SenseCAP Solar P1 carries a 2 MB P25Q16H.

### How flash behaves

Flash takes as long as its data sheet says, so firmware waits for a save here
as it does on the bench:

| flash | clearing 4 KB | writing |
|---|---|---|
| nRF52840, its own | 85 ms, with the processor stopped | 41 µs a word |
| P25Q16H, on the P1 and the XIAO | 8 ms | 2 ms a 256-byte page |
| an ESP32 board's flash | 50 ms | 0.6 ms a page |

**Wear.** Each 4 KB of flash can be cleared so many times: 10,000 for the
nRF52840's own, 100,000 for a separate chip. **Flash wear** on the Device tab
shows how much of that the busiest part has used. After ten minutes of the
board's time it also says how long the flash would last at that pace. The count
carries on when the board restarts, and starts again when the node is wiped.
`board.wear` gives the figures, and a chart can plot them.

![How worn each flash chip is](images/v3-flash-wear.png)

**Losing power.** **Cut power** on the Device tab takes the board's power away
with no warning. **Cut mid-save** waits until the board next clears a page of
its flash, and cuts the power half way through. The page is left part old and
part blank, as a real chip leaves it. Start the node to see what its firmware
makes of that. `node.cut_power` does the same, and with `write` it stops a write
half way instead.

![The buttons, and what they say while waiting for a save](images/v3-cut-power.png)

**Bad addresses.** A board that uses a memory address its chip does not have
crashes, as a real one does. The node shows a note with the address. An
nRF52 board then stays stopped until something restarts it.

![The note on a board that crashed](images/v3-bad-address.png)

### Displays

A board's display is drawn on the node's [Device tab](meshbench-3.html) when its
controller is modelled. Under Renode there are two kinds.

**SPI panels**, an ST7789 and an ST7735, are attached by their clock pin, as
the radio is. On a board where the panel shares the radio's SPI lines they are
told apart by chip select, which is how they are wired in copper.

**I2C displays**, an SSD1306 or an SH1106, are registered on the first TWIM at
their address, `0x3C` on the RAK4631. A transfer to a registered address moves
its bytes through EasyDMA (`TXD` and `RXD` `PTR`, `MAXCNT`, `AMOUNT`) and
follows the shortcuts the driver sets. An address nothing claims is answered
with an address NACK, so a firmware probing for a sensor the board does not
carry gets an answer rather than waiting for one.

The display model takes the controller's control bytes, its column and page
window, its addressing mode and display on and off. Other commands are
consumed with their arguments and ignored, so a firmware that sets contrast or
scrolling sees no error and no effect. The controller's memory is drawn as a
one-bit frame, and an SH1106 is drawn from column 2, where its glass starts.

On a RAK4631 the published v1.17.1 repeater draws MeshCore's own boot screen:
the logo, the version line and `< Repeater >`. The same frame is what
`board.screen` returns.

## Which boards have been run

Every row is a measurement rather than a claim: the firmware is the released
image from MeshCore's own releases, and a blank cell means nobody has watched
that board do that thing.

| Board | MCU | Emulator | build | boot | radio | tx | rx | flood | fem | console | power |
|---|---|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| `Ebyte_EoRa-S3` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Generic_E22_sx1262` | ESP32 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ |
| `Heltec_E213` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_E290` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_mesh_solar` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_t096` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ? | ✓ | ✓ |
| `Heltec_t114` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `heltec_tracker_v2` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_v3` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `heltec_v4` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_Wireless_Paper` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_Wireless_Tracker` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_WSL3` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `LilyGo_T3S3_sx1262` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `LilyGo_TBeam_1W` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `LilyGo_TDeck` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `RAK_3112` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `RAK_4631` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `SenseCap_Solar` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Station_G2` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Station_G3_ESP32` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Tbeam_SX1262` | ESP32 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Xiao_nrf52` | nRF52840 | Renode | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Xiao_S3` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Xiao_S3_WIO` | ESP32-S3 | QEMU | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | – | ✓ | ✓ |
| `Heltec_v2` | ESP32 | - | | | | | | | | | |


✓ passed  ✗ failed  – not applicable  ? not measurable yet  blank not attempted

What the columns ask for:

| column | what it means |
|---|---|
| build | a published image whose digest checks out |
| boot | the emulator attached and the node did not spend the run restarting |
| radio, tx | it put its own unprompted advert on the air |
| rx | it heard another node |
| flood | it forwarded somebody else's packet, judged at the board itself |
| fem | a front-end module was switched in |
| console | it answered `clock` typed at its own console |
| power | it still answered after being left idle |

`flood` is the column worth reading closely, because it is the one that says
the board is a working member of a mesh rather than a node that talks to
itself. It is judged at the board: the packet has to arrive, be recognised as
somebody else's, and go back out.

`Heltec_v2` cannot be run: its radio is an SX1276, and the chip modelled here is
an SX1262. The `Heltec_E290` runs and floods, but its e-paper panel is not drawn.
The `heltec_tracker_v2`'s front-end module is switched by the radio rather than
by a GPIO, so its `fem` column does not apply.

A board with a wiring but no passing check is still offered: Play says nobody
has seen it run, and **Run it anyway** starts it (`sim.unverified_wiring`).

Meshtastic's own nRF52 images start on all six nRF52 boards above. A fresh one
has no region set, and sends nothing until it is given one, as on the real
board.

The table is measured with MeshCore v1.19.0, on MeshBench's builds of Renode and
of QEMU (`-26`), on 22 December 2026. The `Heltec_t096`'s front-end module is
switched by a pin the emulator does not report, so its `fem` cell cannot be
measured.

**Measured one board at a time on an idle machine.** Several emulators at once
will make a twelve core machine fall behind the wall clock, and a board that is
running late looks exactly like a board that is broken - so a row measured
beside seven others is not a measurement.

## Cost and limits

Each emulated node is a separate emulator process running in real time, costing
roughly one core and 150 MB.

**Around eight nodes is the practical ceiling on a twelve core machine.** Past
it nothing reports an error: boot times stretch, simulated time falls behind the
wall clock, and the network appears to go quiet.

Because execution is tied to the wall clock, two runs of the same seed do not
produce the same result. Emulation is therefore used to verify that a release
works, and [native firmware](native-vs-emulated.html) is used for anything that
is measured.

### Lockstep under Renode

An nRF52 board under Renode can instead be run from the engine's clock. It is
opt-in, set in the environment the workbench starts from:

    MESHBENCH_RENODE_LOCKSTEP=1 meshbench

With it set, three things change for every Renode board:

- **The CPU advances only as far as the engine asks.** A clock entry in the
  machine's own virtual time ticks the radio chip once a millisecond, then
  holds the CPU until the engine grants the next millisecond. Renode's virtual
  time comes from the instructions executed, so the CPU and the chip step with
  the engine rather than with the host.
- **Idle time is skipped** rather than waited out on the host clock, since in
  lockstep the engine is the clock.
- **The machine's random numbers are seeded from the node.** The nRF52's RNG
  peripheral is where MeshCore draws its jitter from, and unseeded it gives a
  fresh stream every run.

Two idle runs of two RAK4631 repeaters in lockstep give byte-identical event
logs and identical chip counters.

**It does not make a run reproducible, and `sim.state` still says so.** Console
input reaches the board's UART over a socket on the wall clock, so the lines
provisioning types at boot and any `console.type` land wherever the machine
happens to be, and a loaded machine moves them. Lockstep is also slower: about
five times real time for two boards. QEMU boards are not affected by the
setting and still run free.

### The firmware clock

Running free, a Renode board has two clocks. The radio chip is ticked on the
engine's time, and the CPU runs on the emulator's, which cannot go faster than
the host and goes slower on a busy one. Each timer the firmware sets stretches
against the channel by the ratio between the two.

Two SenseCAP Solar repeaters on a two-hop route ran at 42-53% of the engine's
time. They relayed logins tens of seconds late, and the route looked deaf. In
lockstep the same two boards kept engine time exactly, and the route answered.

The node's **Radio** group shows the ratio as **firmware clock**, and
`nodes.stats` carries it as `firmware_clock`. If it is behind, slow the run
down or set `MESHBENCH_RENODE_LOCKSTEP=1`.

![The firmware clock row, behind the engine](images/radio-firmware-clock.png)

## Assigning an emulated build

In the firmware library, board images are listed alongside native builds. `use
for role` assigns one to every node of that role, and reports how many nodes
that will be before it does. Each of those nodes becomes its own emulator.

![The firmware library, emulated builds included](images/firmware-library.png)

Board images are listed and downloaded through GitHub's API, which allows an
unauthenticated address sixty requests an hour: a handful of board probes. When
the allowance is used up, the refusal says so and gives the time it resets:

    GitHub's API allowance for this address is used up until 14:05; set GITHUB_TOKEN (export GITHUB_TOKEN=$(gh auth token)) to raise it. Already-downloaded images keep working without it

Requests are authenticated with `GITHUB_TOKEN` whenever it is set.

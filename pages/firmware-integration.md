# Running real firmware

Every node in a MeshBench scenario runs an actual MeshCore build. Not a model of
one, not a re-implementation of the protocol: the same source, compiled, running
as a process, keeping its own state on disk.

There are two ways to do that, and they answer different questions.

| | native | emulated |
|---|---|---|
| what runs | MeshCore compiled for the host | the published board image |
| the radio | a shim linked in place of the driver | an SX1262 model over SPI |
| speed | faster than real time on small networks | wall time, always |
| deterministic | **yes** | no |
| cost per node | a few MB, a fraction of a core | ~150 MB, ~1 core |
| used for | studies, CI gates, everything measured | conformance: does this release work |

**Every measurement in this project is native.** See
[Emulating a board](emulation.html) for the other path.

## How a native node is built

`meshcore-native/build.sh <role> [outdir]` compiles MeshCore for the host. It
does three things that are not obvious:

1. **Replaces the radio driver with a shim** that speaks to the channel rather
   than to hardware over SPI.
2. **Provides the Arduino-shaped environment** MeshCore expects: a millisecond
   clock, an RTC, a filesystem, an RNG. The clock is driven by the engine, not
   by the host, which is what makes runs reproducible.
3. **Drops board-specific sources** that cannot compile for a host, and stops
   with a clear error if what remains does not link. A build that half-worked
   would be worse than one that refuses.

Roles map to MeshCore's own examples:

| node kind | role | what it is |
|---|---|---|
| simple repeater | `simple_repeater` | forwards, has a console |
| advanced repeater | `simple_repeater` | same application, different profile |
| companion | `companion_radio` | what a phone attaches to |
| room server | `simple_room_server` | a console like a repeater, but does not relay |
| SDR observer | none | receives, never transmits, runs no firmware |
| emitter | none | a carrier, speaks no protocol |

## Per-node state, and the trap in it

Each node gets its own working directory under `~/.cache/meshbench/nodefs`,
keyed by name. The firmware writes its identity, preferences, channels and
contacts there and reads them back at boot, exactly as hardware does.

> **Saved node state beats a compiled default.** A node that has run before
> loads its stored value and never reaches the changed default. Both arms of a
> comparison then return identical numbers and the change looks inert. It fails
> silently, in both arms, which is the worst way for a comparison to fail.

Two ways out:

- `firmware.wipe`, or the `wipe every node's memory` button in the firmware
  library. Identities regenerate from the run seed, so a wipe costs nothing but
  the next boot.
- `MESHBENCH_NODEFS`, pointing each arm of a comparison at its own storage
  root. This is what the A/B tooling does, so no arm can inherit another's
  state.

## Provisioning: what a node is told at boot

An unprovisioned node advertises the firmware's built-in name, has no position,
believes the time is zero, and holds no regions. It is not broken, and it will
not do anything useful either.

At firmware start each node is given, in order:

```
set name <the node's name on the map>
set radio <MHz>,<kHz>,<sf>,<cr> / tempradio <the same>,1440
time <the scenario's epoch, not the wall clock>
set lat <lat> / set lon <lon>
region put <r> / region allowf <r>   (for each region it holds)
region save
region default <its default scope>
set flood.max.advert <cap>
```

`set radio` is stored and used from the next boot, so `tempradio` follows it to
change the radio at once. A companion has no console and is sent the same settings
as a companion frame.

The clock comes from the scenario rather than the host so that runs stay
reproducible. Regions come from the node itself, because they were observed from
real traffic and are a fact about that node.

<figure>
<svg viewBox="0 0 780 260" role="img" aria-label="The provisioning sequence at firmware start, and what each line establishes">
  <path d="M30 24 V236" stroke="var(--rule)" stroke-width="2" fill="none"/>
  <circle cx="30" cy="36" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="40" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">set name</text>
  <text x="280" y="40" font-size="11" fill="var(--dim)">identity: what its adverts carry</text>
  <circle cx="30" cy="66" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="70" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">time</text>
  <text x="280" y="70" font-size="11" fill="var(--dim)">a shared clock - the scenario&#8217;s, so runs reproduce</text>
  <circle cx="30" cy="96" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="100" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">set lat / set lon</text>
  <text x="280" y="100" font-size="11" fill="var(--dim)">position: what the physics prices</text>
  <circle cx="30" cy="126" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="130" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">region put / allowf</text>
  <text x="280" y="130" font-size="11" fill="var(--dim)">what it relays, observed from real traffic</text>
  <circle cx="30" cy="156" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="160" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">region save</text>
  <text x="280" y="160" font-size="11" fill="var(--dim)">persisted, as hardware would</text>
  <circle cx="30" cy="186" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="190" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">region default</text>
  <text x="280" y="190" font-size="11" fill="var(--dim)">the scope its own traffic goes out on</text>
  <circle cx="30" cy="216" r="4" fill="var(--accent-mark)"/>
  <text x="48" y="220" font-size="11.5" font-weight="600" fill="var(--ink)" font-family="var(--mono)">set flood.max.advert</text>
  <text x="280" y="220" font-size="11" fill="var(--dim)">a hop ceiling on adverts</text>
</svg>
<figcaption>The main console lines, issued in this order at every firmware start.
Before them a node is not broken - and not useful either.</figcaption>
</figure>

### Firmware that is not MeshCore

Provisioning, and every setting an experiment arm pins, is MeshCore's command
line typed at the node's console. A firmware that is not MeshCore refuses each
line, and the only trace is a line in its console:

```
set name Deck  Error: unknown config: name Deck
```

So a build declares the console vocabulary it speaks, its **dialect**:
`meshcore`, the default; `none`, for a firmware with no console; or another
firmware's name. A node running a build whose dialect is not `meshcore` is sent
none of the script. In its place the Provisioning panel shows one comment line
saying why:

```
# Deck runs wadamesh firmware, which does not take MeshCore's console commands: nothing is sent
```

The dialect is what a firmware's command line understands, not how lines
reach it. A firmware whose port carries binary log records takes its lines as
frames, which MeshBench recognises and does by itself; see
[a console of binary records](#a-console-of-binary-records).

An emulated ESP32 is asked before it is told. Its serial port takes bytes
before the firmware reads them, and a firmware that takes the port over by
interrupt can hang on a line that arrives too early. The first eight characters
go alone, and the rest waits until the board echoes them, or for three minutes
where a console never echoes.

The dialect is set in three places:

- **In the firmware library**, the build's own window has a switch, *takes
  MeshCore's console commands*, on by default. Turned off, a build that has
  not named another dialect is recorded as `none`.
- **On import**, `firmware.import` takes `dialect`, so a third-party image is
  never provisioned on its first run.
- **Afterwards**, `firmware.update` takes `dialect`, and `firmware.details`
  reports it.

An [experiment](experiments.html) arm that pins a setting (a path-hash size,
loop detection, CAD, or a `set` line) onto a node whose build does not take
MeshCore's commands is refused by `experiment.start` before the run, naming the
arm and the nodes: a setting that does not apply makes two cells that differ by
nothing. Each node is judged on the build that arm runs it on, and an arm that
only chooses builds is not refused.

**The region half of this is shared code**, in `internal/app/fixture`, used by both
the workbench and the headless test runner. It contains the `#` asymmetry, which
this project has paid for twice, and two copies of that rule would eventually
disagree.

## Talking to a running node

`console.type` runs a line on a node's CLI and returns what it said, which is
the fastest way to find out what a node actually believes rather than what its
configuration was assumed to say.

:::ways
::gui
Open the node's **Console**, type the command, press
Enter.
::socket
```json
{"id":1,"method":"console.type","params":{"node":"Bathgate room","command":"get repeat"}}
```
::python
```python
print(wb.nodes["Bathgate room"].console.ask("get repeat"))
```
::go
```go
reply, err := wb.Node("Bathgate room").Console().Ask(ctx, "get repeat", 100)
```
:::

The command reference is at <https://docs.meshcore.io/cli_commands/>. There is
no `region list` and no `help`; both answer `Err - ??`, which looks like a
broken node and is a command that does not exist.

**Console replies come back empty while a sweep is driving the engine.** The
reply is collected after a 50 ms step and the experiment owns the clock. Stop
the experiment first.

### A console of binary records

Most firmware prints text and reads text. A firmware that logs with defmt
sends binary records instead, each opened by the bytes `0xFF 0x00`, and on
such a port the command line takes only companion frames: a line is a
`CMD_RUN_CLI_COMMAND` frame, and its answer comes back as
`RESP_CODE_CLI_REPLY` frames. Text typed at it is not a frame and is dropped.

MeshBench recognises the port from what the node says. Once a record has gone
past, the console says so in a line of its own:

    (this firmware logs binary records and takes commands as frames: its log is shown as text and what is typed here is sent framed)

From then on the log is shown as text and each line typed in the box is sent
as a frame. Provisioning, the fleet commands, experiment arms and the board
probes send their lines the same way, so they reach the node too.

A defmt record sends the index of its format string and the value of each
argument. The format strings are not on the board at all: they are kept in
the ELF the image was built from, as symbols. Given that ELF, the console
shows every record as it was written - its timestamp, its level and the line
with each value in place, numbers, byte arrays and enums included.

1. Open **Build, Firmware** and the details of the build the node runs.
2. Beside **Symbols**, choose the ELF the image was built from: for a Rust
   firmware, the file under `target/thumbv7em-none-eabihf/release/` that the
   image was made from (`firmware.update` with `symbols`).
3. Start the node, or restart it if it was running.

The ELF must be the one the image was made from: another build's symbols name
other strings at the same indexes. **Clear** removes it. Without it the log is
shown as far as the wire carries it: a string argument is shown whole, and a
line made of numbers alone has no text on the wire and is not shown.

:::ways
::gui
The build's details in **Build, Firmware**: **Symbols**, **Choose
ELF…**.
::socket
```json
{"id":1,"method":"firmware.update","params":{"version":"my-build","board":"Xiao_nrf52","symbols":"/home/me/fw/target/thumbv7em-none-eabihf/release/repeater"}}
```
:::

**What it refuses, and why:** `is not an ELF file, so it carries no symbols`
for anything else, and the change is refused while a node is running the
build, as every change to a build is: stop it first.

## The companion interface

A companion node's serial protocol is offered over TCP or a virtual serial
device, byte for byte as the firmware produces it. That is what the
[Companion bench](app-development.html) is for, and what `meshbench test
-endpoint` exposes headlessly.

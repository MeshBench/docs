# Debugging packet delivery

The event log records a cause for every reception and every failure, so the
question has an answer rather than a theory.

The workflow is a loop: a packet failed, find it on the timeline, read its
cause, follow the cause to the panel that explains it, change the one
variable it points at, and rerun. Because runs are
[deterministic](timing.html), the rerun is an answer: same seed, same
scenario, only your change differs.

## Start with the packet

1. Pause the run.
2. Open **Full**, **Explain**, **Packet**. The list holds the latest
   transmissions, newest first; pick the one that went missing.
3. Read the five rows under it: **Sent by**, **Relayed by**, **Heard, did not
   relay** and **Never heard it**, which is a node a copy got
   near and that did not decode it, and **No copy reached**, which is every node
   too far or too shaded for that.

![Explain, Packet: one flooded message, who relayed it, and who never heard it](images/v3-packet.png)

**Fields** opens the same packet in the panel under the map,
with each receiver, how strong the signal was, and why a reception failed. The
**Timeline** tab beside it draws every transmission as a bar, with a tick for
each reception, red where one failed; clicking either opens its packet. The
verb is `packet.open`.

## The causes, and what each means

| cause | what happened | what to change |
|---|---|---|
| below the demodulator floor | the signal arrived, too weak to decode | height, power, antenna, or a lower spreading factor |
| corrupted by overlap | another transmission arrived at the same time | timing, offered load, relays; and re-run in [waveform mode](rf-simulation.html) before trusting it: calculated mode has no capture effect and overstates collision loss |
| radio was elsewhere | the node was transmitting or on another frequency | scheduling, duty cycle |
| no route | nothing relayed it | regions, `flood_max`, loop detection |
| dropped by region | the node does not hold the scope | the region map, or the scope being sent on |

A collision says where it landed. "Decoded its header, then N symbol(s) were
destroyed" is a frame whose payload failed its CRC; "locked on, then N of its 8
header symbols were destroyed" is a header the receiver could not read. The
receiving node's firmware is told the same thing its radio would report: a CRC
error, with the damaged bytes, or a header error and nothing more. A frame the
receiver could detect and never locked onto, because something stronger
swamped it while its preamble was still to be found, raises nothing, as on the
radio: on a native node the preamble flag stays set until the firmware clears
it, and a receiver re-armed part-way through a frame loses that frame. Only
native firmware builds that support it are told; emulated boards are not yet.

"It did not arrive" and "it arrived 3 dB under the floor" lead to completely
different fixes, which is why the cause is recorded rather than a boolean.

## Working backwards from a missing delivery

<figure>
<svg viewBox="0 0 780 330" role="img" aria-label="Working backwards from a missing delivery, as a decision tree">
  <defs><marker id="dt" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto">
    <path d="M0,0 L10,5 L0,10 z" fill="var(--dim)"/></marker></defs>
  <rect x="12" y="18" width="300" height="52" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="162" y="40" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">Did anybody transmit it?</text>
  <text x="162" y="58" font-size="10.5" fill="var(--dim)" text-anchor="middle">Events, filtered to the origin</text>
  <rect x="452" y="18" width="316" height="52" rx="8" fill="var(--panel)" stroke="var(--warn)" stroke-opacity=".5"/>
  <text x="610" y="40" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">above the radio</text>
  <text x="610" y="58" font-size="10.5" fill="var(--dim)" text-anchor="middle">firmware, scope, or a node not running</text>
  <path d="M312 44 H444" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="378" y="36" font-size="10" fill="var(--faint)" text-anchor="middle">no</text>
  <path d="M162 70 V96" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="176" y="90" font-size="10" fill="var(--faint)" text-anchor="middle">yes</text>
  <rect x="12" y="100" width="300" height="52" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="162" y="122" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">Did a neighbour hear it?</text>
  <text x="162" y="140" font-size="10.5" fill="var(--dim)" text-anchor="middle">receptions at one hop</text>
  <rect x="452" y="100" width="316" height="52" rx="8" fill="var(--panel)" stroke="var(--warn)" stroke-opacity=".5"/>
  <text x="610" y="122" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">a link budget question</text>
  <text x="610" y="140" font-size="10.5" fill="var(--dim)" text-anchor="middle">the link budget for that pair, both directions</text>
  <path d="M312 126 H444" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="378" y="118" font-size="10" fill="var(--faint)" text-anchor="middle">no</text>
  <path d="M162 152 V178" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="176" y="172" font-size="10" fill="var(--faint)" text-anchor="middle">yes</text>
  <rect x="12" y="182" width="300" height="52" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="162" y="204" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">Did the neighbour relay it?</text>
  <text x="162" y="222" font-size="10.5" fill="var(--dim)" text-anchor="middle">a reception with no transmission after it</text>
  <rect x="452" y="182" width="316" height="52" rx="8" fill="var(--panel)" stroke="var(--warn)" stroke-opacity=".5"/>
  <text x="610" y="204" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">the firmware declined</text>
  <text x="610" y="222" font-size="10.5" fill="var(--dim)" text-anchor="middle">the region map, the hop ceiling, loop detection</text>
  <path d="M312 208 H444" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="378" y="200" font-size="10" fill="var(--faint)" text-anchor="middle">no</text>
  <path d="M162 234 V260" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#dt)"/>
  <text x="176" y="254" font-size="10" fill="var(--faint)" text-anchor="middle">yes</text>
  <rect x="12" y="264" width="300" height="52" rx="8" fill="var(--card)" stroke="var(--good)"/>
  <text x="162" y="286" font-size="12" font-weight="600" fill="var(--ink)" text-anchor="middle">Ask the node</text>
  <text x="162" y="304" font-size="10.5" fill="var(--dim)" text-anchor="middle">console.type: what it believes, not what was set</text>
</svg>
<figcaption>Each question is one look, and each
&#8220;no&#8221; names the fix to reach for.</figcaption>
</figure>

1. **Did anybody transmit it?** The **Events** tab under the map, searched for
   the origin's name. If
   there is no transmission, the problem is above the radio: firmware, scope,
   or a node that is not running.
2. **Did a neighbour hear it?** Receptions at one hop. If not, it is a link
   budget question: check **Explain, Link budget and profile** for that pair, in both directions.
3. **Did the neighbour relay it?** A reception without a following transmission
   means the firmware decided not to forward. The usual reasons are the region
   map, the hop ceiling, and loop detection;
   [Testing a repeater](testing-repeaters.html) walks setting one node right.
4. **Ask the node.** `console.type` runs a line on its own CLI and returns what
   it said, which is the difference between what you configured and what it
   believes.

## Reachability is asymmetric

A can hear B while B cannot hear A: different antennas, heights, powers and
noise figures on each end. **Link budget and profile** reports both directions, and a result
that gives one number for "the link" is hiding half the answer.

## Capture the packets

:::ways
::gui
**Explain**, **Capture**, then **Record to a file**, or **Watch live in
Wireshark**, which opens Wireshark with MeshBench's dissector. **Open a
recording** opens a file kept earlier the same way. **Record** at the right of
the panel under the map does all three. Only what is sent while recording is
kept. [Capture to Wireshark](tutorial-wireshark.html) goes through it.
::socket
```json
{"id":1,"method":"capture.file","params":{"path":"/tmp/run.pcapng"}}
```
::python
```python
wb.call("capture.file", {"path": "/tmp/run.pcapng"})
```
::go
```go
_, err := wb.Call(ctx, "capture.file", map[string]any{"path": "/tmp/run.pcapng"})
```
:::

The file is pcapng, which Wireshark reads with the MeshCore dissector in
`tools/dissector/`; `capture.wireshark` is the live stream the button
uses, and `capture.open` opens a file with the dissector loaded.

**Each node has the same number in every capture of a bench:** its place on
the bench, counting from one. The file says which number is which node in its
own comment (Statistics > Capture File Properties in Wireshark, or
`capinfos`). A node added after the capture began takes the next number.

**Capture is started per session, not per run.** A sweep rebuilds the engine
between runs and the capture survives that, but MeshBench has no
capture after a restart until one is started again.

## Read the node's radio

A node's **Radio** group has what the firmware left in the chip's
registers, and what the chip counted. Two rows answer whether the firmware could
have seen a packet at all.

- **IRQ suppressed** sits under the IRQ and DIO1 masks. It counts events the
  chip raised that the firmware's mask kept out of the register. A firmware
  waiting on an interrupt it never enabled looks exactly like a quiet mesh, and
  this row is what tells the two apart. Above zero it is drawn in amber. A chip
  model older than virtual-sx1262 v1.3.2 does not keep the count, and the row
  reads **not counted** rather than 0.
- **Spurious detections** sits under busy time. It counts the false detections
  the faulty chip variants inject, and is 0 on a chip that behaves.
- **Firmware clock**, on an emulated board, is how fast the firmware's own
  clock has run against the engine's. A board running free keeps its radio on
  the engine's time and its CPU on the emulator's. A busy host holds the CPU
  back, and every timer the firmware sets (relay delays, retries, timeouts)
  then takes longer on the air than the firmware meant. Below 90% the row is
  drawn in amber; in lockstep it says so. See
  [the firmware clock](emulation.html#the-firmware-clock).

![The Radio tab of a MeshCore 1.16 repeater: IRQ mask 0x0272, 14 events suppressed, spurious detections 0](images/node-radio-chip-counters.png)

From a script, `nodes.stats` answers the same count as `irq_suppressed`, absent
for a chip that does not keep it, and the clock as `firmware_clock`:
`lockstep`, `ratio` and `behind`, or null for a node that does not report it.

## Common causes that produce no error

- **Regions inferred but never applied.** Everything transmits, nothing relays.
- **A scope written without its hash.** Every repeater derives a different key
  and declines.
- **A node with no firmware version.** Resolves to a build that is not
  published.
- **Saved node preferences from an earlier run.** A changed default never takes
  effect because the node loads its stored value.

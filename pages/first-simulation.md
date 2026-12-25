# Your first simulation

A few minutes from the start screen to a real network relaying real packets
through real firmware. You will open a shipped network, start MeshCore on
every node, send a message and watch it cross the mesh.

## Run it

1. **Open a shipped network.** On the start screen, under the six goals,
   press **Fife strict**: 58 nodes, moving in seconds. **Scotland and
   Ireland** is the full map, 378 nodes, about a minute to start and about
   4 GB of memory. Both are snapshots of ScotMesh, the Scottish community
   mesh.
2. **Press play.** The button in the top bar, above the timeline in Full, or the
   space bar. If a build is
   not on this computer yet, a notice lists what is missing and its size:
   **Download and play** fetches it and starts the run. Each node then
   launches a real MeshCore build and is told its name, position, clock and
   regions. The chip in the top bar counts them: *Real firmware · 56* when
   all are up. Two of the 58 are not MeshCore nodes and run no firmware.
3. **Send a message.** Press **Start screen**, then **Watch a message
   travel**. Pick a sender and a receiver, type a message, and press **Next**.
   Each relay lights the link it crossed, and the panel says when the message
   arrives and over how many hops. [Guided](guided.html#watch-a-message-travel)
   has the detail.
4. **Type at a node.** Click any repeater on the map and open its
   **Console**. Type `advert` and press Enter. That is the node's real command line,
   and the reply is the firmware's own. An advert is MeshCore's announcement
   packet, the thing nodes flood through the mesh.

![A repeater's Console: what it was told at boot, a typed command, and the node's own answer](images/v3-console.png)

> If the mesh looks dead, the usual cause is regions rather than radio. A
> repeater only forwards flood traffic for regions it has been told about, and
> reports no error when it declines. The `-strict` networks carry the real
> regions, so they relay. See [Shipped networks](fixtures.html).

## What you are looking at

- **The map** draws nodes coloured by kind, and links weighted by the weaker
  direction's margin. The buttons along its top switch links, labels,
  coverage, terrain and buildings on and off.
- **The clock** is simulated time, not wall time, and the
  speed beside it is how fast it runs against a watch. Nothing about the
  result changes with the speed. See [Time and determinism](timing.html).
- **The firmware chip** says how many nodes are running real firmware, or how
  many are missing a build.
- **The line along the bottom** carries the honesty line: results are a best
  case. That is a property of the model, explained in
  [Reading a result](results.html).

## Every event, with its cause

Switch from **Guided** to **Full** at the top left. A panel along the bottom
of the window holds the run's record: Timeline, Events, Packet, Log, Nodes,
Scoreboard and Checks.

![Full, Run: the Events tab, searched for one node and paused](images/v3-events.png)

**Events** is the ground truth. Every transmission, reception and miss is a
row, and every miss carries a cause, which is the difference between "it did
not arrive" and "its demodulator was already locked to another packet". The
search box narrows the rows to a node or a cause. The list follows the run
until it is paused, and then counts what it is holding back.

**Scoreboard** counts what each node sent and heard, with its airtime and
duty. From a script those are `airtime_ms` and `duty_cycle_pct` in every
`nodes.stats` row; airtime is cumulative, so the airtime inside a window is
two readings subtracted.

## Where things are

**Guided** starts from a goal. **Full** shows every control, grouped into six
modes at the top right:

| Mode | For |
|---|---|
| **Build** | Set up the network: place and arrange nodes, study area, hardware and antennas, radio and regions, firmware, terrain, coverage |
| **Run** | Make things happen: the clock, scheduled traffic and checks, sending a packet, consoles, the live feed, checkpoints |
| **Explain** | Find out why: one packet at every node, link budgets, routes, the waterfall, the scoreboard, a debugger, captures |
| **Compare** | Measure a difference: experiments, power and solar, load sweeps, the model against the real network |
| **Connect** | Plug real things in: a phone or desktop app, a board's Bluetooth and Wi-Fi, fault injection, the emulated board |
| **System** | The firmware library, downloads and setup, updates, windows and layout |

Each mode has its tools as icons in the toolbar, and the chosen tool's controls
are in the panel on the right. The search box at the top right, or Ctrl+K (⌘K on a Mac), finds
any of them by what it does. [MeshBench 3](meshbench-3.html) describes the
window in full.

## What to try next

- **Ask a question.** The other goals on the start screen are in
  [Guided](guided.html): whether a repeater site would work, why two nodes
  cannot hear each other, whether a firmware change is better.
- **Put traffic on a timer.** Run, Schedule and checks sends a command on a
  repeat: `advert` every thirty seconds keeps the map moving.
- **Break a link.** Drag a hilltop repeater into a valley and watch its links
  thin as the terrain model reprices every path.
- **Ask why a packet failed.** Pick a miss in Events and follow
  [Debugging packet delivery](debugging.html).
- **Compare two settings.** When one run stops being enough,
  [run an experiment](experiments.html).

# Guided: start from a question

Guided is the half of the MeshBench window that starts from what you want to
find out. The start screen offers six goals. Each one opens a short list of
steps in the panel on the right, does the work a step needs, and ends on an
answer in plain words. Every control it uses is also in Full, so a goal is a
route through the same application rather than a separate one.

![The start screen: six goals, and the shipped networks under them](images/v3-start.png)

**Start screen** in the top bar comes back here from anywhere. In a goal,
**Back** returns one step, **Start over** returns to the start screen, and
**Done** closes the steps and leaves the bench as the goal left it.

A goal works on the network that is open. The buttons under the goals open a
shipped network, and **Bring in my real network** imports one; see
[Shipped networks](fixtures.html) and [Importing a network](importing.html).

## Will a repeater here work?

For choosing a site. It places a repeater where you click and says which
nodes it would hear, over the real ground between them.

![Step 2: the new site marked on the map, and three kits to choose from](images/v3-goal-site-kit.png)

1. **Click the map where it would go.** A marker called *New site* appears.
   Click again to move it.
2. **Pick your kit.** *Small* is a Heltec V3 on a 3 m pole at 22 dBm,
   *Typical* a RAK4631 on a 6 m pole at 22 dBm, *Big* a RAK4631 on a 12 m mast
   at 30 dBm. **Something else** opens the full form for any board, height and
   power.
3. **Read the answer.** The node is placed and its links are measured. The
   answer is a count, *It hears 3 nodes*, split into how many it hears
   strongly and how many with little to spare. A link counts only when both
   directions close, because a repeater that hears a node it cannot reach
   relays nothing for it. **Show the ground it covers** draws its coverage on
   the map, with **Get the hills** beside it where some of that ground is not
   downloaded yet, and **Open it as a node** leaves the goal with the node selected.
   **Count the buildings** fetches the houses around the nodes and works both
   the answer and the coverage out again with what they cost.
4. **Keep it or try another spot.** **Done** keeps the node in the network.
   **Remove it and try another spot** deletes it and returns to step 1.

![Step 3: the new site hears one node, strongly](images/v3-goal-site.png)

*It hears nobody from here* is a real answer: no link from that spot closes
both ways with that kit. A taller mast or a different spot is the next thing
to try.

From a script the same steps are `nodes.place`, `coverage.compute` and
`nodes.delete`.

## Watch a message travel

Sends a message on the public channel from one companion and follows it to
another, through the firmware of every node between them.

1. **Pick who sends and who receives.** Both lists hold the network's
   companions and room servers. A network with none says *This network has no
   companions to send from. Place one first.*
2. **Type a message and send.** **Send** starts the firmware if it is not
   running, plays the clock, connects to both companions and sends. While it
   does, the button reads *Starting the firmware…*. If a build is missing, the
   [download notice](meshbench-3.html#when-something-has-not-been-downloaded)
   appears first.
3. **Watch it hop and read the story.** Each relay lights the link it crossed.
   When the message reaches the receiver the panel says so, with the hops and
   the signal the receiver reports: *Arrived at Cai over 2 hops. Received at
   -8 dB SNR.*

![Step 3: the message has arrived, and the links it crossed are lit](images/v3-goal-message.png)

Until then the panel reads *Not at Cai yet*, with the simulated time since
sending. A channel message is sent once and is not acknowledged, so one that
is lost to a collision or a weak link stays lost: **Send it again** sends
another. A message that never arrives on several attempts is a finding about
the network, and [Debugging packet delivery](debugging.html) is how to read
it.

It gives up, and says why, if the firmware is not up within 90 seconds or the
companions do not answer within 30.

The verbs are `companion.connect` and `companion.send`; what arrived is in
`companion.state`.

## Why can't these two hear each other?

Explains one link: whether it closes in each direction, and where the
decibels go.

1. **Click the line between them.** The goal opens with the weakest working
   link already chosen, and says so. Click any other line to change it. Two
   nodes that cannot hear each other have no line: **Two nodes with no line
   between them** offers both lists instead.
2. **Read the verdict.** One of *They hear each other well both ways*, *They
   only just hear each other* and *At least one direction does not close*,
   followed by the margin each way. Under it, each direction opens into its
   budget: transmit power, both antennas, path loss, polarisation mismatch and
   receiver sensitivity, and what is left to spare.
3. **Open the numbers if you want them.** **Open the link tools** switches to
   Full at Explain, Link budget and profile, with the terrain cut between the
   two.

![Step 2: a weak link, with the budget for one direction open](images/v3-goal-link.png)

Both directions are always given, because they differ: the two ends have
different antennas, heights and power. A margin is a best case. The model has
no multipath or body loss, which [Reading a result](results.html) explains.

The verb is `budget.for_selection`, after selecting the pair.

## Is my firmware change better?

Runs the open network under two repeater builds and compares what got
through.

1. **Pick the two builds.** Both lists hold the repeater builds in the
   [firmware library](firmware-library.html). With none it says *No repeater
   builds in your library yet*, and with the same build chosen twice, *Pick
   two different builds: one build against itself has no difference to find.*
   A second build comes from System, Firmware library.
2. **See what will be run.** **Run both** starts it: one flood from the first companion, 90 seconds a
   run, three seeds for each build. Each run is its own engine, so nothing on
   the map changes.
3. **Read the verdict.** A row for each build, with its runs, the share
   delivered, packets sent and airtime, then the verdict in a sentence. The
   second build is measured against the first, and a change counts when every
   run of one build is past every run of the other. **Open the full
   results** switches to Full at Compare, Experiment.

![Step 1 with one build in the library: both lists hold the same build](images/v3-goal-compare.png)

Three seeds separate a large difference from none. A small one needs more
runs, which [Running an experiment](experiments.html) covers. The verbs are
`experiment.define` and `experiment.start`.

## Try an idea quickly

Opens a **Breadboard**: a bench with no map, for a few nodes whose links you
set by hand.

![An empty Breadboard, with the parts on the left](images/v3-goal-bench.png)

1. Drag a part onto the bench, or click it, or reach it with Tab and press
   Enter. Let go anywhere but the bench, a part goes back. *Repeater*, *Companion*, *Room
   server* and *Observer* run a build for this computer. The parts under
   **Devices** are real boards, emulated, and run the image published for
   that board.
2. Pull two nodes together and they hear each other; push them apart and the
   link weakens. Click a link to pin its strength.
3. Press **Play**, click a node, and press **Send an advert** on its Overview.
   The node's own firmware sends it, and the nodes that hear it pass it on.

**Start from** fills the bench for you. A Breadboard is its own bench in
its own tab, and nothing on it changes the network on the map. The rest is in
[Field and Breadboard](meshbench-3.html#field-and-breadboard).

## Connect my phone app

Lets a real MeshCore app talk to a simulated node. A phone app is not a node
of its own: it attaches to a companion. The goal selects the network's first
companion and opens its **Connect** tab, which offers four ways in:

| Way in | What the app sees |
|---|---|
| Phone, over Bluetooth | The companion advertised on this computer's own Bluetooth |
| Phone or computer, over Wi-Fi | A TCP port on this computer |
| Computer, plugged in over USB | A USB serial device, as a board on a cable: browsers and flashers see it |
| Computer, over a serial port | A virtual serial port, for desktop apps (not browsers) |

![A companion's Connect tab](images/v3-goal-app.png)

One app holds a companion at a time, and while it does the window's own
Messages tab for that node stands aside. [App development](app-development.html)
covers each transport and what it needs from the computer.

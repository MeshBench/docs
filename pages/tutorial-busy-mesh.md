# When does a mesh get too busy?

Every message on a MeshCore channel is sent again by each repeater that passes it
on. A repeater cannot listen while it is sending, so past some rate messages
start to go missing. A load sweep finds that rate for one network.

It takes about three minutes.

## 1. Open the load sweep

You need a network with a companion on it, since only a companion starts a
message. Choose **Compare**, then **Load sweep**, and pick the **Sender**.

Where the sender is matters. One beside a well placed repeater fills the whole
mesh. One at the edge fills only its own corner.

## 2. Run it

Press **Run**. The companion sends a message every 4 seconds, then every 2, every
1, and twice a second, for 30 seconds each. Each rate runs three times, and every
node runs its real firmware.

![One companion sending, and the repeaters passing it on](images/tut-busy-running.png)

## 3. Read the answer

![The mesh stops keeping up at one message every 2 s](images/load-sweep.png)

Each bar is how many nodes a message reached. In a mesh that keeps up, the bars
are the same length. Here a message every 4 seconds reaches 5.5 nodes, and one
every 2 seconds reaches 3.8, so this mesh is already losing messages at 2 seconds.

The line under a bar runs from its worst run to its best.

## 4. See what was lost

The last run, the fastest, is still there to look at. Open **Scoreboard**.

![The fastest run: who sent, who heard, and who went over the duty limit](images/tut-busy-score.png)

The counts at the top right say why receptions failed. **Half duplex** is by far
the largest: a node was sending when the message arrived. **Interference** and
**Collision** are messages that landed on top of one another.

**Duty** is the share of the time each node spent sending. Those marked **over**
have passed the limit for the band, so a real network must not be run that way
even where the messages get through.

## What to do about it

- **Shorten the time on the air.** A faster radio preset frees the most, and
  costs range. Change it and sweep again.
- **Pass on less.** A repeater that adds no coverage still sends every message
  again. Turn it off and sweep again.
- **Keep local talk local.** [Regions](tutorial-regions.html) stop a message
  crossing the whole mesh.

## What the answer covers

It is one companion on a quiet network. Real meshes also carry adverts and other
people's messages, so treat the rate as an upper limit.

| what you see | what to do |
|---|---|
| **No companion here** | press **Add** and place one |
| `The mesh keeps up at every rate tried` | the sender reaches few repeaters. Pick another sender |
| it takes twenty minutes | an emulated board is on the network, and runs in real time. Set its **Runs on** to **This computer** |

From a script it is `sweep.run`, then `sweep.results`.

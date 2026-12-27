# Break it, then go back

A simulated mesh is the place to do what nobody should do to a real one. This
keeps a moment of a run, gives the firmware things it should never be given,
takes away a repeater, then goes back to the moment that was kept.

**You need** a network with a repeater and a companion in it. It takes about
five minutes.

## 1. Keep a moment

Press **Play** and send a message, so there is a packet to use later. Choose
**Run**, then **Checkpoints**. Name the moment and press **Keep**.

![A moment kept, 25 seconds in](images/tut-break-keep.png)

A checkpoint holds every node, every setting and the clock, on this computer.

## 2. Hand a radio a damaged packet

Choose **Connect**, then **Fault injection**. Under **Bad packet to a radio**:

1. Choose the repeater under **Node**.
2. Choose one of the packets the run heard under **Packet**.
3. Choose **Bad checksum**, and press **Deliver**.

The packet goes straight to that radio, whatever the distance.

| it arrives as | what the firmware is told |
|---|---|
| **Fine** | a good packet |
| **Bad checksum** | a packet arrived damaged |
| **Bad header** | the start of a packet arrived, and could not be read |
| **No checksum** | a good packet whose sender said it carries no checksum |

## 3. Ask what became of it

A repeater says nothing about a packet it throws away. Press **Ask its counts**.

![The repeater counted it: recv_errors is 1](images/tut-break-counts.png)

`recv_errors` went up by one: the firmware noticed the damage and dropped the
packet. This is `stats-packets`, the same command a real repeater answers.

## 4. Send a companion a command that does not exist

Under **Bytes to a companion**, type `fe 01` and press **Send**. The bytes go to
the companion as if a phone app had sent them. The first is the command, and
MeshCore has no command `fe`.

![The firmware refuses a command it does not know](images/tut-break-command.png)

A firmware that crashes or goes quiet here has a bug that a faulty app could
set off. **Rubbish to a companion** sends something that is not a command at all.

## 5. Take away a repeater

Right-click the repeater in the middle of the map and choose **Remove from the
network**. The links through it go, and the run starts again without it.

## 6. Go back

Choose **Run**, then **Checkpoints**, and press **Go back** beside the moment.
MeshBench asks whether to save the network as it is now: **Don't save** leaves
the file as it was.

![Going back: the run plays from the start to the moment kept](images/tut-break-back.png)

The repeater is back. The run plays from the start to the moment that was kept,
at the speed it is set to, because the firmware has to live through those minutes
to be where it was.

**Messages typed by hand are not sent again.** Messages on the schedule are. To
make a moment come back whole, put its traffic on the schedule first. A bench
with an emulated board comes back to the same time but not to exactly the same
state, and says so.

## Next

- [Timeline and Scoreboard](tutorial-timeline.html) shows what a run did.
- [When your build crashes](tutorial-crash.html) finds out why a firmware
  stopped.

From a script: `session.checkpoint`, `session.restore`, `radio.deliver`,
`companion.raw` with `companion.raw_reply`, and `nodes.delete`.

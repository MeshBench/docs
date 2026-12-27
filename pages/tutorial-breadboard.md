# Build a small mesh on the Breadboard

Put a few nodes on an empty bench, say how well they hear each other, send a
message between them, and watch what it costs a solar repeater.

**You need** nothing but MeshBench. It takes about fifteen minutes.

## 1. Start with an empty bench

Press **New bench** and choose **Breadboard**. A Breadboard has no map: you
decide who hears whom.

## 2. Drag parts on

Drag a **Companion**, a **Repeater** and another **Companion** from **Parts**.

## 3. Link the ones that hear each other

Drag from the small circle on one node to the next. Click a link to set how
strong it is, in each direction, in dBm. Leave the two companions unlinked, so
that only the repeater joins them.

## 4. Press Play

Each node runs real MeshCore firmware. MeshBench offers to download whatever is
missing.

## 5. Send a message

1. Drag a **Phone app** onto the second companion. It connects over Bluetooth.
2. Click it, type a message and send it.
3. Click the first companion and open **Messages**. The message is there, with
   the number of hops it took.

![Three nodes in a row, a phone on the last, and the message it sent under Messages on the first](images/tut-bb-message.png)

## 6. Give the repeater power

Drop a **Battery** and a **Solar panel** on the repeater, then a **Current
meter**. Each shows live figures.

To see a whole day, drop a **Data recorder** on it, choose what to draw, and set
the speed to **As fast as it can**. The battery drains overnight and the panel
charges it from sunrise.

![The recorder: charge, current and solar power over a night and a morning](images/tut-bb-recorder.png)

## 7. Add a real board

Drag a **Heltec V3** on and link it. It runs the file published for the real
board, on its own screen. Adding a part takes the run back to the beginning.

![A Heltec V3 on the bench, linked to the first companion](images/tut-bb-board.png)

**Focus on Heltec V3**, under the bench, fills the window with that one board.
**Whole bench** goes back.

## 8. Save it

Choose **File**, **Save**. Parts, links, builds and instruments are kept
together.

## If it goes wrong

| What you see | Do this |
|---|---|
| A message does not arrive | check that a link joins every pair on the way, and is not **Weak** |
| The run is slower than real time | an emulated board needs more work than a node built for this computer. Remove boards you are not using |
| A bench to begin from would help | **Start from**, under the bench, has ready-made ones |

## Next

- [Will my solar repeater last the winter?](tutorial-solar.html)
- [Develop on a T-Deck](tutorial-tdeck.html)
- [Instruments on the Breadboard](meshbench-3.html#instruments-on-the-breadboard)
  has each one.

From a script: `nodes.place`, `link.pin`, `sim.play`, `companion.send`.

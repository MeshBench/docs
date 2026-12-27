# Timeline and Scoreboard

The **Timeline** shows what each node did and when. The **Scoreboard** adds it
up: who used the air, and how much of that was worth it.

**You need** a network that has run for a minute or two. It takes about five
minutes.

## 1. Read the Timeline

Open **Timeline** in the panel under the map. Each node has a row, and time runs
from left to right. The blue line is now.

| mark | what it is |
|---|---|
| orange | the node sent a packet |
| violet | it heard one |
| amber | one arrived and could not be read |

Marks close together, moving from row to row, are one message being passed on.

## 2. Open a row

Press the arrow beside a node's name. What it sent, heard and missed go on rows of
their own, with a count.

![A row opened: two packets sent, four heard, and the ones it missed](images/tut-time-row.png)

The dot at the left starts and stops the node.

## 3. Open a mark

Point at a mark to see what it was. Click it to open the packet, as in [Read a
packet](tutorial-read-packet.html).

## 4. Show more time

Choose **10 min**, **1 hour** or **Whole run** at the top of the Timeline.

Drag the blue marker ahead to run to that time. Drag it back to open the last
packet sent by then. A run only goes forward, so this does not rewind it. **Run**,
**Checkpoints** keeps a moment to go back to:
[Break it, then go back](tutorial-break.html) shows how.

## 5. Open the Scoreboard

![The Scoreboard, sorted by airtime](images/tut-time-score.png)

| column | what it counts |
|---|---|
| **Airtime** | how long the node has spent sending |
| **Duty** | that, as a share of the time. Amber is near or over the limit |
| **Delivered** | packets that reached somebody for the first time |
| **Relayed again** | receptions by nodes that already had the message |

Click a heading to sort by it. **Last minute** and **Last 10 minutes** count only
that much of the run.

A repeater with plenty under **Relayed again** and little under **Delivered** is
using air without reaching anybody new.

## Next

[When does a mesh get too busy?](tutorial-busy-mesh.html) raises the traffic until
messages start to be lost.

From a script, `nodes.scores` answers the Scoreboard, and `sim.run` runs ahead.

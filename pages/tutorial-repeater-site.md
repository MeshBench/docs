# Will a repeater here work?

Try a site before anybody climbs it: click the map, pick the kit, and read how
many nodes it would hear.

**You need** a network open that the repeater would join. It takes about three
minutes.

## 1. Pick the question

In **Guided**, press **Start screen** and choose **Will a repeater here
work?** From Full, right-click the map and choose **Try a new repeater here**.

## 2. Click where it would go

A marker called *New site* appears. Click again to move it, then press **Next**.

## 3. Choose the kit

| kit | what it is |
|---|---|
| **Small** | Heltec V3, 3 m pole, 22 dBm |
| **Typical** | RAK4631, 6 m pole, 22 dBm |
| **Big** | RAK4631, 12 m mast, 30 dBm |

**Something else** opens the full form for any board, height and power. Press
**Place it**.

## 4. Read the answer

The panel says how many nodes the site hears, how many of them strongly, and
how many with little to spare. A link counts only when both ends hear each
other, because a repeater that hears a node it cannot reach relays nothing for
it.

The first spot here is in a small town. It hears one node, with little to
spare.

## 5. See the ground it covers

Press **Show the ground it covers**. The colour is where a radio on foot would
hear the repeater and be heard by it. The brighter it is, the more there is to
spare.

![The ground the site in the town covers](images/tut-site-ground.png)

The map can reach further than the hills already on this computer. Where it
does, the answer says so and **Get the hills** gives the size of the download.
Press it, and the coverage is drawn again once they arrive.

## 6. Count the buildings

Press **Count the buildings**. The houses around every node are downloaded once
and kept, which can take a few minutes. The links are then measured again and
the coverage drawn again, with what the walls cost taken off.

![The same site with the buildings counted: the ground beyond the town is gone](images/tut-site-buildings.png)

The ground on the far side of the town is out of reach now. **Leave buildings
out** takes them away again, to compare.

Buildings are fetched around the nodes on the map at the time. After another
site is placed, the button says **Get the new buildings**.

## 7. Try somewhere else

Press **Next**, then **Remove it and try another spot**, and click a different
place.

![The same kit on higher ground, hearing five nodes](images/tut-site-answer.png)

The same kit on a hill away from the houses hears five nodes, four of them
strongly, with the buildings counted.

## 8. Keep it

Press **Next**, then **Keep it**. The repeater is in the network and runs real
firmware at the next Play.

## What the answer leaves out

The answer is an estimate. There are no reflections and no trees, and buildings
are left out until they are counted. A link with a few decibels to spare here
can fail on a wet day, so look for a site with strong links, or two ways round.
See [Reading a result](results.html).

## Next

[Coverage maps and gaps](tutorial-coverage.html) asks the same of a whole
network. [Why did my message not arrive?](tutorial-lost-message.html) follows a message
through the network to where it stopped.

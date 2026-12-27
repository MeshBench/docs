# Coverage maps and gaps

See where a network is heard, where it is not, and which places hang on a
single repeater.

**You need** a network with repeaters in it. It takes about five minutes, and
longer on a large network.

## 1. Open Coverage

Choose **Network**, then **Coverage**.

## 2. Draw where the network is heard

Set **Ask** to **Where anything is heard** and press **Draw**.

![Coverage of a whole network](images/tut-cov-heard.png)

Every coloured place hears at least one repeater. The key in the panel says how
much there is to spare. Teal is one way: somebody there hears the network and
cannot answer it.

If the hills under part of the map are not on this computer, **Get the hills**
under the map fetches them and draws it again.

## 3. Draw where nobody is reached

Set **Ask** to **A planning question**, leave **Question** on **Where nobody is
reached**, and press **Draw**.

![The gaps, in red](images/tut-cov-gaps.png)

Red is ground no repeater reaches. Much of it can be mountain nobody visits, so
look for the red over roads, villages and the nodes that matter.

## 4. Add it up

Press **Add up** for the picture as three numbers.

| number | what it says |
|---|---|
| **Ground nobody reaches** | the share of the area drawn with no coverage |
| **Repeaters heard, on average** | how many repeaters a covered place has to choose from |
| **Ground one failure would cut off** | the share that hears exactly one repeater |

## 5. Count the buildings

Press **Count the buildings**. They are downloaded once for the ground around
the nodes, and the same question is drawn again.

![The numbers with the buildings counted](images/tut-cov-sums.png)

Here the ground nobody reaches goes from 48% to 55%. In a town the difference
is larger than in open country.

## 6. Find what hangs on one repeater

Change **Question** to **Repeaters heard** and press **Draw**.

![How many repeaters each place hears](images/tut-cov-redundancy.png)

Orange hears one repeater, and loses the network when that one fails. To see
which one it is, change **Question** to **Strongest repeater** and draw again.

![Which repeater serves each place](images/tut-cov-best.png)

## What to do with a gap

Right-click the map in or beside the gap and choose **Try a new repeater
here**. Draw the same question again afterwards and compare the numbers. A
repeater that fills a gap and is not itself linked to the others adds coverage
that goes nowhere, so check its links too.

## Next

[Will a repeater here work?](tutorial-repeater-site.html) goes through trying a
site.

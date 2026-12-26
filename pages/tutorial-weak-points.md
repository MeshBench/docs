# The repeater everything depends on

Some repeaters can fail and nobody notices. Others take part of the network with
them. This finds the ones that matter, and gives the nodes behind them a second
way round.

**You need** a network on the map with its links measured. It takes about three
minutes, and no firmware has to run.

## 1. Open Weak points

Choose **Network**, then **Weak points**. It is also in Explain.

![Weak points: Summit Mast, without which two nodes are cut off](images/tut-weak-open.png)

Each row is a repeater whose loss would cut other nodes off, with the worst at
the top. Under the list are two more figures:

| it says | it means |
|---|---|
| **3 repeaters could fail with nobody else cut off** | the network has another way round each of them |
| **6 nodes cannot reach the rest already** | they are apart from the largest part of the network now, whatever fails |

## 2. See who hangs on it

Press the repeater's name. The nodes that would be cut off are listed under it,
and the map dims everything else.

![Summit Mast and the two nodes behind it, with the rest of the map dimmed](images/tut-weak-row.png)

Press the name again to bring the whole map back.

## 3. Give them a second way round

Look for a hill that both the cut-off nodes and the rest of the network can see.
Right-click it and choose **Add a repeater here**.

![A new repeater, with links to both sides](images/tut-weak-added.png)

Its links are measured straight away. A second route needs a link to each side,
so a repeater that reaches only one of them changes nothing.

## 4. Ask again

Go back to the **Weak points** tab. It is worked out again whenever the links
change.

![Summit Mast now cuts off one node instead of two](images/tut-weak-again.png)

Here one of the two nodes has a second way round. The other still hears only
Summit Mast, so it needs a repeater of its own nearby. **Undo** takes the new
repeater away if the site was wrong.

## How it is worked out

A link counts when it closes in both directions. Only repeaters pass messages
on: a companion that hears two repeaters does not join them. Each repeater is
left out in turn, and whoever can no longer reach the largest part of the
network is cut off. The verb is `plan.weak_points`.

It says nothing about how busy a repeater is. Two routes on paper can still
share one crowded repeater when the network is busy, and the
[Scoreboard](meshbench-3.html) shows that from a run. The links are a best case,
so a second way round with little margin may not be there on a bad day.

## Next

[Will a repeater here work?](tutorial-repeater-site.html) measures one site
before a mast goes up.

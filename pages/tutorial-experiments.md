# Is it better, or was it luck?

One run with a setting changed says very little. Radio is partly chance: who
repeats first, and who talks over whom. An experiment sends the same message
under each setting, several times, with the same chance dealt to both, and says
whether the difference holds.

This one asks whether repeaters should wait longer before they repeat. It takes
about ten minutes, most of it the computer's.

You need a network with at least one companion on it. Two or more sending is
better: with one sender, every repeat can give the same numbers.

## 1. Open an experiment

Choose **Compare**, then **Experiment**. It opens on **Set up**.

## 2. Say what changes

1. Under **Compare**, tick the repeater firmware and press **Use this build**.
2. In **Try a setting at several values…**, choose **wait before repeating
   (txdelay)**.
3. Type the values, with commas: `0, 2`. Press **Cross**.

Two chips appear, one for each value. Each is an *arm* of the experiment.

![Two values of one setting, and three companions sending](images/tut-ab-setup.png)

**Another setting…** takes any setting a repeater's console has, by the name you
would type after `set`. To compare firmware instead, tick two builds and press
**Compare these 2**.

Change one thing at a time. Two settings with three values each is nine arms, and
harder to read.

## 3. Say who sends

Press **All 3**, or add companions one at a time. They send at the same moment,
which is when a waiting time matters most. **The message itself** spreads them out,
makes the message longer, or sends it to a region.

## 4. Run it

Press **Run 8 runs**: two arms on four seeds. A *seed* is one roll of the dice, and
seed 1 is the same roll for both arms.

When it finishes, choose **Results**.

![Four seeds: three of four, which could be the seed](images/tut-ab-four.png)

Waiting longer delivered more on average. It did so on three seeds of four, and
that happens by chance often enough that MeshBench says **could be the seed**.
The line above it is about a different number, the extra copies repeaters sent,
which did change every time.

## 5. Add seeds until it settles

Go back to **Set up**, make **Seeds** `1 2 3 4 5 6 7 8`, press **Set**, and run it
again.

![Eight seeds: seven of eight, likely real](images/tut-ab-eight.png)

Seven of eight: **likely real**. In this network, waiting longer got the message to
about a third more nodes.

Read the coloured grid by column. A column that is brighter nearly all the way
down is a difference. One that is bright here and dark there is luck.

## What the answer covers

It is an answer about **this network, with these senders**. The same setting on a
network where nobody talks over anybody changes nothing, and
`No difference. Every arm produced the same numbers.` is a result too.

Repeaters that wait longer also deliver later, and send more copies. The table
shows what was sent and the time on the air beside what was delivered, so you can
see what the gain cost.

**Export…** saves the set-up and every run's numbers to a file. From a script the
same experiment is `experiment.define`, `experiment.vary`, `experiment.start` and
`experiment.results`.

## When it does not work

| what you see | what to do |
|---|---|
| **Nobody sends yet** | add a companion under **Who sends** |
| every seed gives the same number | add another sender, or switch the radio model to waveform mode |
| `No difference worth reporting` | the arms differ less than the seeds do. Add seeds, or accept that it makes no odds here |
| `These runs could not be compared` | a node is running on an emulated board, which keeps its own time. Set **Runs on** back to **This computer** |

[Test a firmware branch](tutorial-firmware-branch.html) uses the same machinery
from Guided, with fewer choices.

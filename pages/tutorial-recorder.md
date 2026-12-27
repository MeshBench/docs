# See what your repeater is doing

A repeater on a hill says little about itself. On a Breadboard it can be wired
to instruments: a meter for its current, a scope for the packets it hears, and a
recorder that charts any reading it has over time.

**You need** an internet connection the first time, for the board's firmware and
the recorded day. It takes about ten minutes.

## 1. Start with a busy repeater

Press **New bench** and choose **A day of real traffic**. It opens a Breadboard
with one repeater on a SenseCAP Solar board, a battery, a panel, a traffic
generator and a data recorder, already wired.

![The bench, with a meter and a scope added](images/tut-rec-bench.png)

## 2. Drop a meter on it

Drag **Current meter** and **Signal scope** from **Instruments** onto the
repeater.

| instrument | what it shows |
|---|---|
| **Current meter** | what the repeater drew over its last ten seconds |
| **Airtime** | the share of time it spends transmitting |
| **Signal scope** | the signal-to-noise ratio of each frame it heard. A red bar is one it did not decode: hover over it for who sent it and why it was lost |
| **Data recorder** | any of its readings over time |

## 3. Play a recorded day

Click the traffic generator, choose a day as in
[Which build is easier on the battery?](tutorial-power.html#2-give-both-the-same-day),
and press **Play the day**.

## 4. Open the recorder

Click the recorder. Its window fills the bench, with every reading the board
publishes on the left and the chart on the right. It records all of them while
the run plays, ticked or not, so a reading ticked later shows its past too.

**Start from** chooses a ready-made set.

![Where the current goes](images/tut-rec-power.png)

**Power breakdown** splits the current into its parts, stacked, so the top of
the chart is the total. The bar beneath gives each part's share: transmitting,
receiving, the processor, and the board itself. In this busy hour, sending took
half the current and listening a quarter.

**Why packets were lost** counts each cause: two packets colliding, the receiver
already busy with another, the repeater transmitting at the time, or a signal
too weak to hear. On a small bench like this one, every line can stay at zero.

The other sets are **Current**, **Battery and solar**, **Traffic**, **Processor
and radio**, and **Memory and storage**. Tick or untick any reading in the list
to make your own. Readings in the same unit share a chart.

![Processor and radio, with the heard rate added](images/tut-rec-custom.png)

## 5. Keep it

**Save PNG** writes the chart with its title and key. **Save CSV** writes
the ticked readings, one column each, for a spreadsheet. **Last 10 min** sets how far back
the recorder keeps, so choose **Whole run** before a long one.

From a script, `node.channels` answers every reading, and `node.heard` the
frames the scope draws.

## What the figures are

An emulated board is measured from its own hardware. A repeater running on this
computer has no board to measure, so its current is worked out from its airtime
and marked **≈**. [The data recorder](meshbench-3.html#the-data-recorder) lists
every reading.

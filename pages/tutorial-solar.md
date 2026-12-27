# Will my solar repeater last the winter?

A solar repeater that is healthy in June can be dead by Christmas. This runs a
whole year of sunshine at the repeater's own spot, with its battery, its panel
and what its firmware draws, before any of it goes up the hill.

**You need** a network on the map with firmware to run on it, and an internet
connection the first time, for the sunshine. It takes about five minutes.

## 1. Say what powers it

Click the repeater, then open **Power**.

![Summit Mast's battery and panel](images/tut-solar-power.png)

| setting | what to put |
|---|---|
| **Battery** | the chemistry: Li-ion, LiFePO4 or alkaline |
| **Capacity** | what is printed on the cell, in mAh |
| **Cells** | how many are in series. Cells side by side add to the capacity instead |
| **Panel** | the watts on its label. Nought is no panel |
| **Panel faces** | the compass bearing it points to: 180 is south |
| **Panel tilt** | nought lies flat, 90 stands upright |

The verb is `node.power`. The example is one 3,500 mAh Li-ion cell and a 1 W
panel lying flat.

## 2. Press Play

The sun is that of the date beside **Play**. Click it to try another day.

Let the run go on for at least a minute, so there is something to measure. A
busy repeater draws more than a quiet one, so a run with ordinary traffic in it
gives a better answer than a silent one.

## 3. Run the year

Press **Run the year**. The first time, it fetches a year of measured sunshine
and temperature for that place.

![Flat on 100 days of the year](images/tut-solar-flat.png)

The first line is the answer. This one goes flat on 100 days, most of them from
November to February. The chart is the lowest charge of each day: point at it
for the figure. **A full pack lasts** is how long the battery carries the
repeater with no sun at all, which is the figure to look at for a week of snow.

**Drawing** says where the current came from. *Measured on its board* is read
from an emulated board's own hardware. *From its airtime* is worked out from how
long it spent sending, at a typical board's currents.

A node that has not run for a minute is refused with "… has not run long enough
to measure what it draws: play at least a minute first". **Run at that**, beside
the message, runs the year at a share of the time spent sending instead.

## 4. Tilt the panel

The winter sun is low, so a flat panel catches little of it. Set **Panel tilt**
to 60. The year runs again by itself, and 100 days becomes one.

## 5. Try the next panel up

Set **Panel** to 2.

![With 2 W tilted at the winter sun, it lasts the whole year](images/tut-solar-lasts.png)

It lasts the year, and its worst day still leaves 65% in the battery. Tilting
the panel did more than doubling it would have done, and cost nothing.

## Leave some room

Shade from hills and trees, and snow lying on the panel, are not counted. A site
that lasts with 5% to spare is a site that fails in a bad winter. The verb is
`power.year`, which answers the lowest charge of every day.

## Next

[A year on solar](meshbench-3.html) for two repeaters side by side compares what
two firmware builds do to the same battery.

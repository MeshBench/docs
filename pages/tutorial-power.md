# Which build is easier on the battery?

Two firmware builds can pass the same messages and still empty a battery at
different speeds. This puts two builds on two copies of the same solar board,
flies one recorded day at both, and reads what each one draws. Then it does the
same for a single setting.

**You need** an internet connection for the two builds and the recorded day. It
takes about fifteen minutes, most of it waiting.

## 1. Start from the template

Press **New bench** and choose **Compare two firmwares**. It opens a Breadboard
with two repeaters on SenseCAP Solar boards, a battery and a panel each, a
traffic generator wired to both, and a comparison wired to both.

![The two newest releases, offered together](images/tut-power-builds.png)

If the board's builds are not on this computer yet, the two newest releases are
offered together. Press **Download**. Repeater A takes the newest and Repeater B
the one before. To compare others, click a repeater and choose from **Build**
under **Firmware**.

Both boards are emulated, and what runs on them is the published image, byte for
byte. The current is measured from the board's own hardware: how long the radio
spends in each state and how hard the processor works.

## 2. Give both the same day

Click the traffic generator.

![A recorded day, from one observer](images/tut-power-day.png)

1. Open **Or a day from CoreScope** and put in the address of a CoreScope
   server.
2. Press **List observers**, then choose one under **Heard by**. Its day is
   every packet it heard.
3. Choose the day and press **Fetch this day**.
4. Set **From** to a busy hour. The run starts there, and so do the sun and the
   batteries.

A recording of your own works too: **Choose a CSV…** takes a file with
`timestamp` and `raw_packet` columns.

## 3. Play the day

Press **Play the day**. Both boards start, and each packet reaches both of them
at the same instant.

![Two releases, a few minutes in](images/tut-power-level.png)

The comparison card shows each repeater's average current, the charge it has
used, and the gap between them in words.

**A small gap is not a result.** A few minutes hold only a few packets, and one
long message sent by one repeater and not the other moves the figure. Here the
gap was 4% after four minutes and under 1% ten seconds later, so these two
releases draw about the same. Trust a gap that keeps its size as the run goes
on.

## 4. Change one setting

Click Repeater B. Under **When its firmware starts**, type:

```
powersaving on
```

![Power saving, set as the firmware starts](images/tut-power-setting.png)

Each line is typed into the repeater's console every time it starts, and the
panel says how many were answered. Press **Reset**, then **Play**, and the same
day runs again from the start.

![Power saving against without](images/tut-power-saving.png)

This gap is real. It was 9% after a minute, 16% after two, and then held at 18
to 19%: 12.9 mA without power saving, 10.4 mA with it.

## 5. Carry it through a year

Click the comparison and press **Run the year for both**. It takes what each one
drew and runs it through a year of measured sunshine, on its own battery and
panel.

![A year for both](images/tut-power-year.png)

On this board's battery and a 1.5 W panel lying flat, the repeater without power
saving goes flat on 50 days of the year. With it, on 8.

The run has to have played for a minute first. Shade and snow are not counted,
so treat the answer as the best case. **Save as CSV…** keeps every reading of
the run.

From a script, `node.power` answers what a node draws and `power.year` runs its
year.

## Next

[Will my solar repeater last the winter?](tutorial-solar.html) finds the battery
and panel a repeater needs. [Test a firmware branch](tutorial-firmware-branch.html) puts
a build of your own in the comparison.

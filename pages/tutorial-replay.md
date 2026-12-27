# Replay real traffic

A mesh that is quiet on the bench can struggle on a real evening. This takes a
day of packets that a real station heard, sends it into a chain of repeaters,
then changes one setting and sends the same evening again.

**You need** the address of a CoreScope server, or a recording of your own. It
takes about fifteen minutes, most of it waiting: the evening plays at its own
speed.

## 1. Build something to test

Press **New bench** and choose **Chain of five**: five repeaters in a line, each
hearing only its neighbours. Any Breadboard works.

## 2. Drop in a traffic generator

Drag **Traffic generator** from **Instruments** onto the first repeater. It is
wired to it at once. Dropped on empty space it is not wired: drag one of its
sockets to a repeater.

## 3. Choose the day

Click the generator.

![Choosing a day and the hour to start at](images/tut-replay-day.png)

1. Open **Or a day from CoreScope** and put in the server's address.
2. Press **List observers** and choose one under **Heard by**.
3. Choose the day and press **Fetch this day**.
4. Set **From** to a busy hour, such as 19:00. Times are UTC.

**Choose a CSV…** takes a recording instead: a file with `timestamp` and
`raw_packet` columns, which openHop's repeater database exports.

## 4. Play it

Press **Play the day**, then **Done**.

![The generator feeding the first repeater](images/tut-replay-chain.png)

The generator's card draws the day by the hour and counts the packets it has
sent. Each goes out byte for byte at the moment it was heard, and the repeaters'
own firmware decides what to do with it. On the **Timeline**, each packet steps
down the chain.

## 5. Read how each one coped

After five minutes press **Pause** and open **Scoreboard**.

![Five minutes of one evening: every repeater sent 16](images/tut-replay-before.png)

Every repeater here passed on nearly everything, and each spent a little under
4% of its time sending. [Timeline and Scoreboard](tutorial-timeline.html) says
what each column means.

## 6. Change one setting and run it again

Click **R3** and type this under **When its firmware starts**:

```
set flood.max 3
```

R3 now passes on nothing that has already been through three repeaters. Press
**Reset**, **Start again**, then **Play**, and stop at the same time as before.

![The same evening: R3 passes nothing on](images/tut-replay-after.png)

The packets were the same, so the difference is the setting. These had already
crossed a repeater or more before they were recorded, and two more here, so R3
held back all of them and nothing reached R4 or R5. On a real chain that is a
limit set too low.

## What it can and cannot tell you

- It answers how repeaters handle traffic like that evening's: how much they
  send, what collides, what a setting saves.
- It is what one station heard, not everything that was sent. Packets that
  station missed are not in it.
- Nobody answers. A message in the recording reaches no phone, so replies that
  a change would have caused do not happen.

## Next

- [Which build is easier on the battery?](tutorial-power.html) sends one day to
  two boards and compares what they draw.
- [Is it better, or was it luck?](tutorial-experiments.html) runs a comparison many times
  over.

From a script: `replay.observers`, `replay.fetch`, `replay.source`,
`replay.frames` and `replay.status`.

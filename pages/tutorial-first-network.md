# Your first network

Two villages with a hill between them cannot hear each other. A repeater on the
hill joins them up. By the end, a message typed in one village arrives in the
other, carried by real MeshCore firmware over real ground.

**You need** MeshBench open. It takes about five minutes. The first Play
downloads the firmware if it is not on this computer yet.

## 1. Start a new network

1. Press **New bench**, and under **Field** choose **Start empty over a place**.
   A Field is the real map, with its hills.
2. Type a town, a hill or a region, such as `Moel Siabod`, and press **Start**.
   The map opens there.

## 2. Put a companion in each village

A companion is the radio a phone talks to.

1. Right-click the map where the first village is, and choose **Add a companion
   here**.
2. In its properties, click **Name**, type the village's name and press Enter.
3. Do the same for the village on the other side of the hill.

![Two companions either side of a hill, with no line between them](images/tut-first-villages.png)

There is no line between them, and **Hears** says `0 nodes`: the hill is in the
way.

## 3. Put a repeater on the hill

Right-click the summit and choose **Add a repeater here**. It gets a 10 m mast,
an antenna and the newest firmware on this computer.

![A repeater on the summit, with a line to each village](images/tut-first-hill.png)

The lines are links worked out from the ground between each pair. A solid one
works in both directions. If a line is missing or faint, move the repeater a
little: press **M**, then drag it, and Ctrl Z puts it back.

## 4. Press Play

Press **Play**, above the timeline, or the space bar. A green dot beside each
name means its firmware is running.

## 5. Let them find each other

Click a companion's name in the timeline and press **Advert**. Do the same for
the other. An advert says a node is here, and the repeater passes it on.

## 6. Send a message

1. Click the first companion and open **Messages** in its properties.
2. Type a message and press Enter. It goes out on the Public channel.
3. Click the other companion and open its **Messages**.

![The message in the second village's Messages, one hop away, with the timeline below](images/tut-first-arrived.png)

The message says who sent it, how many hops it took and how strong it was. In
the timeline, the orange block is a transmission and the thin line under it is
another node receiving it: up to the hill, then down the other side.

## 7. Save it

**File**, **Save**, and type a name. The nodes, their settings and where they
stand open again as they were left.

## If it does not work

| what you see | what to do |
|---|---|
| "no place called …" | check the spelling, or try a bigger place nearby |
| **Download and play** | press it: the firmware is not on this computer yet |
| the message is not in the second village | look at the line from the hill to each village. A faint one is too weak, so move the repeater or raise its **Height** |

## Next

[Will a repeater here work?](tutorial-repeater-site.html) tries a site before
anybody climbs it.

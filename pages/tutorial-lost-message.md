# Why did my message not arrive?

Follow a message from node to node, find where it stopped, and fix the gap.

**You need** a network with two companions in it. It takes about five minutes.

## 1. Press Play and send a message

Press **Play**, click the companion that sends, open **Messages** and send
something. The example sends from Ana, in the west, to Bo, in the east.

## 2. Look at the other end

Click the other companion and open its **Messages**. *Nothing on this channel
yet* means it did not arrive.

## 3. Ask what became of it

Click the sender again, open **Node** in its properties and press **Last
send**.

![Last send: five repeaters carried the message, and no copy reached Bo](images/tut-lost-last-send.png)

Find the node that should have had it. The row it is in says what went wrong:

| row | what happened | what to try |
|---|---|---|
| **Heard, did not relay** | it got there and was not passed on. The reason is beside the name | check its regions, and that it is a repeater |
| **Never heard it** | a copy came close, and was too weak or talked over | open **Events** for the reason at each node |
| **No copy reached** | nothing got near it | look at the ground, in the next step |

Five repeaters carried this one, and Bo is under **No copy reached**.

## 4. Click the link that should have worked

Click the faint line between the last repeater that had the message and the one
nearest the receiver, then press **Work out why**.

![Work out why: a ridge 95 m above the line of sight](images/tut-lost-blocked.png)

It names the cause. This one is a hill standing 95 m into the line of sight, so
more power does not help, and height or another path does.

If there is no line to click, choose **Explain**, **Link budget and profile**,
and pick the two nodes.

## 5. Put a repeater where both can see it

Right-click high ground that looks both ways and choose **Add a repeater
here**. Solid lines to both sides mean it fills the gap. If they do not appear,
drag it, or undo with Ctrl Z and try another spot.

![A repeater on the hill above Bo, with links to both sides](images/tut-lost-repeater.png)

Adding a node to a running network starts it again from the beginning.

## 6. Send it again

Send from the same companion, then open **Messages** at the other end.

![The second message in Bo's Messages, two hops away](images/tut-lost-arrived.png)

## Next

[Debugging packet delivery](debugging.html) goes further: every field of the
packet, every receiver, and why each one missed it.

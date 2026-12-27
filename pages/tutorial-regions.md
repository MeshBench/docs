# Regions and flood scope

A flood crosses every repeater that can hear it. A *region* keeps it inside one
area: a message is sent under a region's name, its *scope*, and only repeaters
holding that region pass it on. This sets a region up, breaks it, and finds the
repeater that turned the message away.

**You need** a network with a companion at each end, such as the one from
[Your first network](tutorial-first-network.html), and firmware to run on it. It
takes about five minutes.

## 1. Give every node the region

Choose **Network**, then **Change many nodes**. Under **Regions**, type the
region's name and press **Set on all** (`nodes.regions`).

![Change many nodes, with the region typed in](images/tut-reg-all.png)

The box starts from the regions the network holds already. What is typed
replaces them. Several names go in with a space between them. `hills` and
`#hills` are the same region.

## 2. Take one repeater out of it

Click the repeater that the far companion depends on. In its **Node** group,
clear **Regions** and press Enter. A repeater set up without the region is one
of the commonest faults on a real network, and nothing on the repeater itself
says so.

## 3. Press Play, and send under the region

Press **Play** and wait for the opening adverts to finish. Click the companion
that sends, open **Messages** and set **Scope** to the region
(`companion.scope`). Then send a message.

![The companion's Messages, with its scope set](images/tut-reg-scope.png)

The other companion receives nothing.

## 4. Ask what became of it

Click the sender again, open **Node** and press **Last send**.

![Last send: Harbour Light heard the message and did not relay it](images/tut-reg-why.png)

**Heard, did not relay** names the repeater and says why: *sent to region hills,
and it is in no region*. The message reached it. Its firmware decided not to
pass it on.

## 5. Put it back, and send again

Type the region into that repeater's **Regions**. A running node is told
straight away and does not restart. Send the message again, and it arrives.

![The message at the far companion, two hops away](images/tut-reg-arrived.png)

## Floods with no region

A message with an empty scope is not tied to any region. Whether a repeater
passes it on is a separate setting: **Change many nodes** has **Floods with no
region**, with **Relay** and **Refuse** (`nodes.allow_flood`). It takes effect
as each node next starts.

## Regions from a real network

A network brought in from CoreScope arrives without its regions, because no
node list carries them. They are worked out from the traffic, as
[Importing a real network](importing.html) describes. Until they are applied,
scoped messages go nowhere while adverts still cross the whole map.

## Next

[Why did my message not arrive?](tutorial-lost-message.html) covers the other
reasons a message is lost.

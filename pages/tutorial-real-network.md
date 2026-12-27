# Your real network, compared

Bring in a network from the site that watches it, then check the model against
what its radios heard.

**You need** the address of a CoreScope or Beacon site that covers the network.
The comparison in steps 3 to 5 needs CoreScope. It takes about five minutes.
The network in the pictures is made up.

## 1. Open an empty network

Press **New bench** and choose **Bring in my real network**.

## 2. Look, then import

Paste the site's address and press **Look**. This only reads: it says how many
nodes there are, how many give no position, and how many are roughly placed.

Press **Import**. The nodes land on the map and every link between them is
worked out over the real ground.

![Eleven nodes imported, with the links the model expects](images/tut-real-import.png)

A large site covers more than one area. Set **Study area** first to bring in
only the part that matters.

## 3. Compare it with what was heard

Choose **Compare**, then **Against the real network**. Give the address, choose
how far back to read, and press **Fetch**.

![The model is 5.1 dB too kind, from 312 matched receptions](images/tut-real-compare.png)

| row | what it says |
|---|---|
| **The model is** | how far the predictions are from what was heard. *Too kind* means the real links are weaker |
| **Give or take** | how much single links differ from that |
| **Matched** | receptions between two nodes that are both on the map |
| **Past what a radio reports** | links too strong for a radio to give a true figure. They are left out of the difference |
| **Not loaded here** | receptions from nodes that are not on the map |

A handful of matches says little. Read a week rather than a day if **Matched**
is small.

## 4. Correct it

**Correct to** adds the difference to every link as extra loss, for the clutter
and trees the model does not know about. The links are worked out again, and
the comparison with them.

![After the correction the model is 0.9 dB too kind](images/tut-real-corrected.png)

**Default** takes the correction off. It is one figure for the whole network, so
it does not repair a single link that is wrong for its own reason, such as an
antenna height that was never entered.

## 5. See what was heard

Open **What the real network heard** for the receptions themselves. Click a
column to sort by it, and hover a row for the full time and the packet.

![The receptions behind the comparison](images/tut-real-heard.png)

## Next

[Will a repeater here work?](tutorial-repeater-site.html) tries a new site on
the corrected network.

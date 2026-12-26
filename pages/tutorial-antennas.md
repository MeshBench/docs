# Antennas: height, type and direction

See what a taller pole, more gain or a beam would do for a repeater before
buying one.

**You need** a network with repeaters in it, in **Full** mode, with the hills
downloaded. It takes about five minutes.

## 1. Pick a repeater

Click it on the map. Its properties open at the right.

## 2. See what it covers

Under **Node**, press **Coverage**.

![What the repeater covers as it stands](images/tut-ant-before.png)

The status line gives the share of the area drawn that hears it. The coverage
stays on the map, and is drawn again after every change below.

## 3. Raise it

Open the **Antenna** group and change **Height**. It is the height of the
antenna above the ground, not above the sea.

![The same repeater, 25 metres up](images/tut-ant-raised.png)

Raising it from 8 to 25 metres fills in the valley behind the first ridge, and
the ground it reaches goes from 14.8% to 15.7%. What height wins depends on what
stands in the way: on a summit it is little, behind a ridge it can be
everything. The links are measured again at the same time.

## 4. Change the type

| type | how it spreads its signal |
|---|---|
| **Isotropic** | the same in every direction, up and down as well: a reference, not a real antenna |
| **Dipole** | all round, 2.15 dBi |
| **Collinear** | all round, flattened towards the horizon, with the **Gain** set beside it |
| **Yagi** | one strong direction, with **Points to**, **Beamwidth** and **Front to back** |

Set **Type** to **Yagi** and **Gain** to what its label says. It points north
until it is turned.

## 5. Aim it

Choose a node under **Aim at**. The bearing between two placed nodes is worked
out exactly, and the answer says how strong the antenna is that way.

![The Antenna group with a Yagi aimed](images/tut-ant-panel.png)

![The beam towards the node it was aimed at](images/tut-ant-aimed.png)

The ground ahead of the beam gains. Behind it the antenna is 20 dB weaker than in
front, which is what **Front to back** sets. A Yagi joins two places. A repeater that serves people all round it is usually worse
off with one.

## 6. Put it back, or keep it

**Undo** takes back one change at a time. **Reset** on the group puts the
antenna back to how it was when the node was picked.

## What else the group sets

- **Tilt down** points the beam below the horizon, which is what a mast on a
  summit does to reach the town under it.
- **Cable loss** is what the cable and connectors take before the antenna. A
  long thin cable can lose everything a better antenna wins.
- **Polarisation** has to match at both ends: vertical against horizontal costs
  20 dB, and circular against either costs 3 dB.

The verbs are `nodes.antenna`, which changes one node, a kind or every node, and
`node.aim`.

## Next

[Coverage maps and gaps](tutorial-coverage.html) does the same for the whole
network.

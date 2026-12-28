# Terrain, buildings and study area

Every answer stands on three things: the hills between the nodes, the buildings
in the way, and which nodes are counted at all. This sets all three.

**You need** a network on the map, and an internet connection the first time.
It takes about five minutes.

## 1. Open Terrain and buildings

Choose **Network**, then **Terrain and buildings**.

![The Terrain and buildings panel](images/tut-ground-open.png)

The first line says what the links stand on.

| it says | it means |
|---|---|
| **Ground: here for every link** | the hills under every link are on this computer |
| **Ground: partly here** | some links cross ground that is missing, and show more reach than the real place has |
| **Ground: bare earth** | none of it is here, so every link is worked out as if the land were flat |

MeshBench fetches the hills under the links by itself when a network opens,
unless downloads are switched off.

## 2. Get the hills for the whole area

Press **Download**. It says how many tiles there are and how large they are
first. These are the hills beyond the links, which coverage maps and nodes added
later stand on. They are kept, and the links are measured again over them
(`terrain.prefetch`).

## 3. Add the buildings

Press **Fetch**. The footprints come from Microsoft and OpenStreetMap, for the
ground around the nodes, and are switched on when they land (`environ.fetch`).

![Buildings switched on](images/tut-ground-buildings.png)

Here the network goes from 17 links to 12: the other five lose too much in the
houses they cross to be counted. **Turn off** leaves the buildings out again without removing
them. A download made for somewhere else is marked **Another area**, because its
buildings are not around these nodes.

## 4. Look at one link

Click a link's line on the map, then press **Work out why**.

![The ground between two nodes](images/tut-ground-link.png)

The drawing is the ground between the two ends. The line is the line of sight,
and the band round it is the space the signal needs clear.

## 5. Set a study area

Choose **Network**, then **Study area**. Type a council, county, town or island
and press **Find**.

![Two places with the same name](images/tut-ground-find.png)

Where two places share a name, each says what it is. Press **Add** beside the
right one. Its outline appears on the map as a dashed line, which the **Study area** button
under the map hides and shows. Pressing its
name brings all of it into view. Several areas can be added together, and
**From file** takes an outline from a GeoJSON file.

## 6. Trim the network to it

A repeater a little way over the line is still heard inside it, so **Keep around
it** sets how far outside a node still counts (`study.margin`).

![Five nodes outside the study area](images/tut-ground-trim.png)

The panel says how many nodes are further out than that. The button under it
removes them (`boundary.prune`), and **Undo** brings them back.

## What is still left out

Trees, reflections and the weather are not in the answer. It remains a best
case, and [what it does not do](what-it-does-not-do.html) lists the rest.

## Next

[Coverage maps and gaps](tutorial-coverage.html) uses the same hills and
buildings to draw where the network is heard.

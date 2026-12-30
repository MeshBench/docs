# Importing a real network

A shipped network is a snapshot. To work on the network as it is today, import
it from a live source.

A *region* is held by a node and decides what it relays; a *scope* rides a
packet and decides who relays it. The distinction runs through every step
below, and [the concepts page](concepts.html) has the full table.

## What can be imported

| source | what it provides |
|---|---|
| CoreScope | nodes, positions, and the packet history regions are inferred from |
| Beacon | nodes, positions and default scopes |
| a CSV, KML, KMZ or GPX file | named places, such as a survey or a map's own export |
| a JSON export | a network somebody else built |

## The order, which matters

Each step depends on the one before it, and a skipped step produces a network
that looks fine and behaves wrongly.

<figure>
<svg viewBox="0 0 780 250" role="img" aria-label="The six import steps, and what skipping each one costs">
  <defs><marker id="ip" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto">
    <path d="M0,0 L10,5 L0,10 z" fill="var(--dim)"/></marker></defs>
  <rect x="12" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="71" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">boundary.set</text>
  <text x="71" y="60" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">boundary.accept</text>
  <text x="71" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">the study area,</text>
  <text x="71" y="95" font-size="9.5" fill="var(--dim)" text-anchor="middle">once per area</text>
  <text x="71" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">skipped: a country</text>
  <text x="71" y="163" font-size="9.5" fill="var(--warn)" text-anchor="middle">arrives for a county</text>
  <path d="M130 72 H138" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#ip)"/>
  <rect x="140" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="199" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">import.set_source</text>
  <text x="199" y="60" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">import.fetch</text>
  <text x="199" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">read the feed,</text>
  <text x="199" y="95" font-size="9.5" fill="var(--dim)" text-anchor="middle">nothing changes yet</text>
  <text x="199" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">&#160;</text>
  <path d="M258 72 H266" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#ip)"/>
  <rect x="268" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="327" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">import.commit</text>
  <text x="327" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">replace-all or add</text>
  <text x="327" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">skipped: described,</text>
  <text x="327" y="163" font-size="9.5" fill="var(--warn)" text-anchor="middle">never applied</text>
  <path d="M386 72 H394" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#ip)"/>
  <rect x="396" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="455" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">boundary.prune</text>
  <text x="455" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">drop what fell</text>
  <text x="455" y="95" font-size="9.5" fill="var(--dim)" text-anchor="middle">outside</text>
  <text x="455" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">skipped: strays keep</text>
  <text x="455" y="163" font-size="9.5" fill="var(--warn)" text-anchor="middle">answering questions</text>
  <path d="M514 72 H522" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#ip)"/>
  <rect x="524" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="583" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">firmware.set</text>
  <text x="583" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">a build per node,</text>
  <text x="583" y="95" font-size="9.5" fill="var(--dim)" text-anchor="middle">by role</text>
  <text x="583" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">skipped: resolves to a build</text>
  <text x="583" y="163" font-size="9.5" fill="var(--warn)" text-anchor="middle">that is not published</text>
  <path d="M642 72 H650" stroke="var(--dim)" stroke-width="1.6" fill="none" marker-end="url(#ip)"/>
  <rect x="652" y="26" width="118" height="92" rx="8" fill="var(--card)" stroke="var(--rule)"/>
  <text x="711" y="46" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">infer.run</text>
  <text x="711" y="60" font-size="10" font-weight="600" fill="var(--ink)" text-anchor="middle" font-family="var(--mono)">infer.apply</text>
  <text x="711" y="82" font-size="9.5" fill="var(--dim)" text-anchor="middle">regions from a week</text>
  <text x="711" y="95" font-size="9.5" fill="var(--dim)" text-anchor="middle">of real traffic</text>
  <text x="711" y="150" font-size="9.5" fill="var(--warn)" text-anchor="middle">skipped: adverts flood,</text>
  <text x="711" y="163" font-size="9.5" fill="var(--warn)" text-anchor="middle">scoped messages vanish</text>
  <text x="390" y="216" font-size="11" fill="var(--dim)" text-anchor="middle">Every step can be skipped without an error; the amber lines are what each skip looks like later.</text>
</svg>
<figcaption>The order matters because each step feeds the next - and a
skipped one fails silently, later, looking like bad RF.</figcaption>
</figure>

![Import a network after Look: how many nodes would come and how many are left out, with the ways to import in the button's menu](images/v3-import.png)

The whole chain is on **Build**, **Import a network** - and from Python or Go it is one call, `wb.live.pull(url)` /
`wb.Live().Pull(ctx, url, 0, 0)`, which runs fetch, commit, inference and
apply together. The steps below are for doing it a step at a time.

### From a Beacon server

1. In **Build**, **Import a network**, set **From** to **Beacon**.
2. Type the server's address. **Access token** is only for a server that asks
   for one: it is used for that look and not kept.
3. **Look**, then **Import**.

Beacon does not say how good a position is, so every node it gives counts under
**Rough position**. It does not give the packets its observers heard, so
regions cannot be worked out from it: *regions are read from a CoreScope site's
traffic*. Each node does arrive with the default scope the server knows. The
verb is `import.fetch` with `kind` set to `beacon`.

### From a file of positions

![Three places read from a CSV file, ready to import](images/v3-import-file.png)

Set **From** to **A file** and choose it, or drop the file on the window. The
verb is `import.file`.

| file | what is read |
|---|---|
| CSV, TSV or TXT | a row for each place, under a first line naming the columns, such as `name,lat,lon,height`. The latitude and longitude are in degrees; a mast height in metres and a kind are read where there are columns for them |
| KML or KMZ | every placemark that is a point, as Google Earth and My Maps export them |
| GPX | every waypoint |

A row with no position is counted under **No position** and left out.

## 1. Choose the area first

The import is filtered by the chosen boundary, so setting it first avoids
fetching a continent to keep a county.

:::ways
::gui
Open **Build**, **Study area**, type the place and add it. Add each area the
study needs - areas union, so Scotland plus Ireland is two of them. The Import
panel shows the one in force under **Study area**.
::socket
```json
{"id":1,"method":"boundary.set","params":{"query":"Fife"}}
{"id":2,"method":"boundary.accept"}
```
::python
```python
print(wb.boundary.use("Fife"))   # searches, accepts, and says what it chose
```
::go
```go
studying, err := wb.Boundary().Use(ctx, "Fife")
```
:::

Areas union, so Scotland plus Ireland is two accepts. Boundaries come from
OpenStreetMap and are cached; a hand-drawn latitude and longitude box keeps
null-island nodes and cuts coastline wrongly.

![Build, Study area: Gwynedd added, with every node inside it](images/boundary-panel.png)

## 2. Fetch and commit

:::ways
::gui
Paste the deployment's address and press **Look**. The panel says how many
nodes there are to bring, how many have no position, how many fall outside the
area and how many have only a rough position. Nothing changes until
**Import**, which has the number on it. **▾** beside it chooses **In place of
what is here** (`replace-all`) or **Beside what is here** (`add`).
::socket
```json
{"id":3,"method":"import.set_source","params":{
   "source":"corescope","url":"https://your-corescope.example"}}
{"id":4,"method":"import.fetch"}
{"id":5,"method":"import.commit","params":{"strategy":"replace-all"}}
```
::python
The Python client shapes the whole chain rather than this single step:
`wb.live.pull(url)` runs fetch, commit, inference and apply in one call.
For just this step, send the socket verbs above with `wb.call(verb, params)`.
::go
The Go client shapes the whole chain rather than this single step:

```go
found, err := wb.Live().Pull(ctx, url, 0, 0)
```

For just this step, send the socket verbs above with `wb.Call(ctx, verb, params)`.
:::

There are two strategies. `replace-all` clears the current nodes and starts
from the import; `add` keeps them and puts the imported nodes alongside.
Anything else is refused with an error naming the two.

**Nodes are filtered at ±1 km position uncertainty.** A node whose position is a
guess would answer a reach question with a guess. Some tens of nodes typically
sit at latitude and longitude zero, and some have no position at all; both are
dropped, and the counts are reported.

### Traffic from the real network

An imported network is silent apart from its own adverts, so messages cross it
more easily than they do in real life. **Traffic**, in Import a network, reads up
to the last 24 hours of packets from the CoreScope site and plays them at the pace
they were heard (`traffic.fetch`).

A flood is handed to the first repeater here that really carried it, and its
firmware decides what to do with it. A directed packet is sent by each repeater
here on its route. Adverts from nodes that are already here are left out, because
they send their own.

Packets no observer heard are missing, and so are traces. Many paths use one-byte
hashes, which several repeaters share, so some packets start at the wrong one.

## 3. Prune

:::ways
::gui
**Build**, **Study area** counts the nodes that fall outside. **Remove them, keep
15 km around** takes them off the network. The margin keeps what is just over
the line, because a repeater a few kilometres outside the area is still heard
inside it.
::socket
```json
{"id":6,"method":"boundary.prune"}
```
::python
```python
wb.call("boundary.prune")
```
::go
```go
raw, err := wb.Call(ctx, "boundary.prune", nil)
```
:::

Removes anything outside the chosen areas, and reports the before and after
counts.

## 4. Give the nodes firmware

Imported nodes carry no firmware reference, which resolves to MeshCore `main`,
for which nothing is published. A run then fails with firmware on none of the
nodes.

:::ways
::gui
In the [firmware library](firmware-library.html), press **Use on…** on
the build each role should run, tick its nodes and confirm.
::socket
```json
{"id":7,"method":"firmware.set","params":{
   "node":"Abernethy Repeater","role":"simple_repeater","version":"repeater-v1.17.0"}}
```
::python
```python
wb.firmware.use_what_is_here()   # newest on-disk build, per role
```
::go
```go
_, err := wb.Firmware().UseWhatIsHere(ctx)
```
:::

**Pass a node.** `firmware.set` with a role and no node applies to every node
that runs firmware *and sets its role*, so three calls in a row convert the
whole network three times rather than pinning three roles.

## 5. Infer the regions, and apply them

Transport regions are not in any node API. They are inferred from days of packet
traffic, by matching each packet's transport code against candidate region keys.

:::ways
::gui
On the Import panel, under **Regions**, choose how much **Traffic** to go by and
press **Read**. When the result is there, press **Apply**. The panel reports how
many nodes changed.
::socket
```json
{"id":8,"method":"infer.run","params":{"hours":168}}
{"id":9,"method":"infer.result"}
{"id":10,"method":"infer.apply"}
```
::python
Already covered if the import came in through `wb.live.pull(url)`, which ends
with this step. On its own:

```python
wb.call("infer.run", {"hours": 168})
wb.call("infer.apply")
```
::go
Already covered by `wb.Live().Pull`. On its own:

```go
_, err := wb.Call(ctx, "infer.run", map[string]any{"hours": 168})
_, err = wb.Call(ctx, "infer.apply", nil)
```
:::

`infer.apply` is a separate call and returns how many nodes it changed. A
result of zero means inference ran and nothing was written. A healthy total
can still hide gaps: inference only reaches nodes seen in the traffic, so a
quiet repeater can come through with no regions at all. The Nodes table's
region column says which, and over the socket `nodes.list` carries `regions`
per node; widen the `hours` window if the feed is thin.

**Without this step no *scoped* message relays.** A scoped message is sent by
its originator and dropped by every repeater, with no error anywhere. Adverts
are unscoped and flood regardless, exactly as widely as with regions, so
pressing **advert** is not the test: send on the channel and watch whether
anything but the sender hears it. And because this step also gives each node
its default scope, a mesh without it originates nothing scoped at all.

The result lists how many nodes hold each region. Choosing a scope only a
handful hold produces the same silence for the same reason.

## 6. Save it

:::ways
::gui
**File**, then **Save** (Ctrl+S, or ⌘S on a Mac).
::socket
```json
{"id":11,"method":"project.save","params":{"name":"my-network"}}
```
::python
```python
wb.project.save("my-network")
```
::go
```go
name, err := wb.Project().Save(ctx, "my-network")
```
:::

A saved project holds the nodes, the boundary polygons, the seed, the traffic
schedule and the assertions, so it opens later with no network access and no
re-inference.

## 7. Write scopes with the hash

A region is spelled two ways, and both are correct:

| where | form |
|---|---|
| a node's console | bare: `region put sco` |
| a scope on the wire | prefixed: `#sco` |

The key in a packet is a hash of the prefixed form. Sending on `sco` produces a
key no repeater holds, and every one of them declines to forward without
reporting anything.


## If nothing relays

The four silent failures above, in the order to check them:

1. **Regions inferred but never applied.** Adverts flood, scoped messages
   vanish. Press **Apply** under **Regions**, and confirm the count.
2. **A quiet node with no regions.** The total was healthy, one repeater was
   not. The Nodes table's region column says which; over the socket,
   `nodes.list` carries `regions` per node. No console command reads them
   back: `get repeat` reports whether repeating is on, a different question,
   and answers `on` on a node with no regions at all.
3. **No firmware version.** Imported nodes resolve to an unpublished build
   until step 4 gives them one.
4. **A scope without its hash.** Sending on `sco` keys packets no repeater
   matches. Write `#sco`.

[Debugging packet delivery](debugging.html) picks up from here with the full
cause-by-cause workflow.

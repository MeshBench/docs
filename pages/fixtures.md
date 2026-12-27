# Shipped networks

Real networks you can load and run without importing anything, built from live
CoreScope with the transport regions the real nodes actually hold. A result on
one of these is a result about a real topology rather than about a lattice.

![fixture-scotland-ireland loaded: 378 nodes across Scotland and Ireland, links weighted by margin](images/workbench-plan.png)

| network | boundary | nodes | repeaters | companions |
|---|---|---|---|---|
| `fixture-fife` | Fife | 58 | 46 | 9 |
| `fixture-scotland` | Scotland | 161 | 142 | 16 |
| `fixture-scotland-ireland` | Scotland, Ireland and Northern Ireland | 378 | 336 | 39 |

Each carries one of every node kind that exists: simple repeater, advanced
repeater, companion, room server, SDR observer and emitter. The imported network
supplies the repeaters and companions because that is what ScotMesh has; the
other four are placed, and they hold the regions their nearest neighbours hold.

## Loading one

:::ways
::gui
1. **File**, then **Open a saved network**.
2. Choose a fixture. `-strict` or `-permissive`; read the next section before
   choosing.
3. **Simulation**, then **Start firmware on every node**, and wait for the
   count to reach the node total. At 378 nodes this takes a minute and about
   4 GB.
4. Press play.
::socket
```json
{"id":1,"method":"project.open","params":{"name":"fixture-scotland-ireland-strict"}}
{"id":2,"method":"sim.start"}
```
::python
```python
wb.project.open("fixture-scotland-ireland-strict")
wb.sim.start()
wb.firmware.wait_started(timedelta(minutes=10))
```
::go
```go
if err := wb.Project().Open(ctx, "fixture-scotland-ireland-strict"); err != nil {
    log.Fatal(err)
}
if err := wb.Sim().Start(ctx); err != nil {
    log.Fatal(err)
}
if err := wb.Firmware().WaitStarted(ctx, 10*time.Minute); err != nil {
    log.Fatal(err)
}
```
:::

## Strict and permissive, and why it matters

**`-strict`** carries the regions the real nodes hold and nothing else. Use this
for "would this work on ScotMesh", because it forwards what ScotMesh forwards
and drops what ScotMesh drops.

**`-permissive`** additionally types `region allowf *` into every transmitting
node at boot. It was written in the belief that the wildcard is the parent of
every region, so a flood would be forwarded whatever its scope.

> **The two fixtures behave identically.** MeshCore matches the wildcard
> against *unscoped* floods only, and a factory-fresh node's wildcard already
> allows them. A scoped flood is matched against the node's named regions
> alone, and the wildcard is not among them. So `region allowf *` clears a
> deny a fresh node never had, and never makes a scoped packet forward. That
> is why a controlled run flooding a scope only one node holds gave 51
> transmissions and 521 receptions strict against 51 and 520 permissive: the
> same configuration, measured twice. Use strict. The permissive file is kept
> so a fixture that has typed `region denyf *` somewhere can undo it.

What a mesh with no regions applied actually does: it relays every unscoped
flood, adverts included, exactly as widely as one with them, and drops every
scoped packet without a word. What `infer.apply` changes is which scoped
traffic each node forwards and, through the default scope it sets in the same
stroke, whether the mesh's own traffic is scoped at all.

 The `meshbench test` runner prints a `PERMISSIVE:` line when one is loaded; the workbench does not yet announce it.

## The `#` asymmetry

A region is spelled two different ways and both are correct:

| where | form | example |
|---|---|---|
| repeater console | **bare** | `region put sco` |
| scope on the wire | **`#`-prefixed** | `#sco` |

The key in the packet is `sha256("#sco")[:16]`. Ask a companion to send with
scope `sco` and it keys its packets `sha256("sco")`, which matches no repeater
in existence: every one of them receives the packet, derives a different key,
and declines to forward it. **There is no error anywhere.** Write the scope with
the `#`.

## Running one as a test

```
meshbench test -fixture fixtures/fixture-fife-strict.json -junit out.xml
```

Real firmware on every node, the fixture's assertions checked, JUnit written,
and a non-zero exit if anything failed. The assertion shipped with each fixture
is deliberately one: "at least 10 nodes hear something", which fails the moment a
mesh stops relaying.

There is no duty-cycle assertion, on purpose. The runner adverts every node
inside the first thirty seconds so a run has traffic quickly, and a busy
repeater relaying fifty-six adverts in that window reached 37% duty, far above
anything a real network shows where adverts are hours apart. Asserting on that
would be asserting on the harness.

## Measured links

A fixture can replace the terrain model on a pair of nodes with a loss somebody
measured. `links` names the two nodes and the path loss between them:

```json
"links": [
  {"a": "Pole", "b": "West Lomond", "loss_db": 145,
   "note": "West Lomond status last_snr, median of 20, 2026-12-09"}
]
```

That pair runs on the figure. Every other pair is still priced from the ground.
The flat excess loss is not added to a pinned pair, because a measurement
already contains the clutter and feeder losses the excess stands in for. Each
end's transmit power and antenna gain still apply, so a link that is weaker in
one direction stays weaker in that direction.

To turn a reported SNR into `loss_db`, add the receiver's noise floor to get
the received power, then subtract that from the sender's transmit power and
gains. A repeater's status reply gives `last_snr` and `noise_floor` for the
packet it just received. With the sender at 22 dBm, an SNR of −6.75 dB and a floor of
−116 dBm, the received power is −122.75 dBm, so with no antenna gain configured
the loss is 144.75 dB.

`note` is optional and is not read by the simulation. Use it to say where the
number came from: a figure in a fixture with no source is a fudge factor.

You can also pin a link in the workbench. Cut through two nodes with the map's
link tool, and the Link panel offers a measured path loss and a note. **pin**
runs the pair on it and redraws the margins. A pinned pair shows the measured
loss beside the model's, and **unpin** puts it back. Scripts use
[`link.pin`](reference-control.html#link-pin) and
[`link.unpin`](reference-control.html#link-unpin).

`serve`, `test`, the workbench, experiments and sweeps all honour the pins, and
saving a project writes them back. A pin that names a node the fixture does not
have, joins a node to itself, gives a loss that is not a positive number, or
pins the same pair twice is refused when the file is opened, with the file
named.

A fixture with pinned links is format 2. A build that reads only format 1
refuses it rather than run the modelled losses without saying so. A fixture
without links is still written as format 1, so older builds keep opening it.

## Provenance

Built 12 August 2026 from live CoreScope, 37,870 packets over 168 hours of
traffic, regions inferred and applied. Imported nodes are filtered at ±1 km
position uncertainty: a node whose position is a guess would answer a reach
question with a guess.

**There is no sensor kind in the model**, so no fixture has one. MeshCore
publishes sensor builds and the firmware catalogue parses the role, but the
simulator's node kinds are repeaters, companion, room server, observer and
emitter. Said here so a reader is not left wondering.

# Running an experiment

An experiment starts as a question: does my branch relay more than `dev` on
this network, does raising the hop cap buy delivery or just airtime. The
machinery exists to answer it credibly: a control arm as the baseline, one
variable changed per arm, several seeds per arm, and the difference read
against the control's own spread rather than against hope.

A sweep is a matrix, not an A/B: arms crossed with seeds, run one at a time
against the same network, with the results tabulated side by side.

## Running one

1. **Load the network.** A [shipped `-strict` fixture](fixtures.html) is the
   usual arena. Everything below holds it constant, so pick it first.
2. **Open Full, Compare, Experiment.** It has three tabs: **Set up**,
   **Results** and **Runs**.
3. **Set the constants.** `experiment.base` holds what every arm shares, most
   importantly the firmware versions for the roles you are *not* varying. A
   freshly imported node carries no firmware reference at all, which resolves to
   MeshCore `main`, for which nothing is published, and the sweep dies on its
   first run.
4. **Define the arms, including a control.** Each arm is a label plus what
   differs: a firmware version, a loop-detection setting, a path-hash size, a
   CAD setting. The control is the unchanged source under a second label; if
   the control arms disagree, nothing else measured that day means anything.
   Over the socket an arm object takes `label`, `repeater_version`,
   `companion_version`, `path_hash_mode`, `rep_path_hash`, `loop_detect`,
   `cad`, `spread_ms` and `set`; any other field, or a value the setting
   cannot take, is refused with `bad_params` and the arms already defined are
   kept, so a misspelt setting cannot run as a second control arm. An arm
   that pins a setting onto a node whose build does not take MeshCore's console
   commands is refused when the experiment starts; see
   [firmware that is not MeshCore](firmware-integration.html#firmware-that-is-not-meshcore).
5. **Choose seeds and senders.** Pick senders spread across the map rather
   than the first few in the list: a cluster of neighbours contends with itself
   instead of with the mesh. `experiment.senders` takes the node names.
6. **Start it, and watch the log.** Each run boots every node's firmware,
   settles, sends, and tears down. Runs go as fast as the computer can step
   them, and not at the pace of a clock. Only a network with an emulated board
   takes the simulated time in real time.
7. **Export.** `experiment.export` writes the whole experiment to a JSON file:
   the definition, every run's raw numbers and the means per arm. Each run
   carries `chip`, what every node's radio counted over the run, measured from
   the same point as the delivery totals, so the boot and the advert settle are
   in neither. Two arms that deliver identically can still differ in what their
   firmware read from the chip, and this is where that shows.

![Compare, Experiment, Set up: two builds compared, the senders, seeds and run length](images/v3-experiment.png)

The button at the foot of **Set up** says how many runs it will make and how
much simulated time they cover.

:::ways
::gui
On **Set up**: tick the builds under **What changes between runs** and press
**Use this build**, or **Compare these** with several ticked. **Try a setting
at several values** multiplies the arms by that setting. Add companions under
**Who sends**, set the seeds and the length of each run, and press **Run**. The
**Runs** tab fills as each finishes, and **Results** sets the arms side by
side. A run nobody sends in is refused, since it would measure nothing.
::socket
```json
{"id":1,"method":"experiment.senders","params":{"senders":["Abernethy Repeater","Largo Law","Cluny Clay","West Lomond"]}}
{"id":2,"method":"experiment.define","params":{
   "arms":[{"label":"control","repeater_version":"repeater-v1.17.0"},
           {"label":"my branch","repeater_version":"my-arm"}],
   "seeds":[1,2,3],"scope":"#sco","run_for_ms":90000}}
{"id":3,"method":"experiment.start"}
{"id":4,"method":"experiment.state"}
{"id":5,"method":"experiment.export"}
```
::python
```python
wb.call("experiment.senders", {"senders": ["Abernethy Repeater", "Largo Law"]})
wb.call("experiment.define", {"arms": [...], "seeds": [1, 2, 3],
                              "scope": "#sco", "run_for_ms": 90000})
wb.call("experiment.start")
```
::go
Neither client shapes the experiment verbs yet; both drive the raw calls, so
the socket tab is the reference:

```go
_, err := wb.Call(ctx, "experiment.start", nil)
```
:::

## What comes out

| metric | meaning |
|---|---|
| `tx` | transmissions, summed over every node |
| `rx` | successful receptions |
| `delivered` | unique deliveries - a message reaching a node it had not reached |
| `redundant` | receptions of something already heard, the cost of flooding |
| `collisions` | receptions lost to overlapping transmissions |
| `airtime_ms` | total time the network spent transmitting |
| `rx_spread` | how much `rx` varied across the arm's seeds - the arm's own noise floor |
| `at_risk_2db` | deliveries within 2 dB of the demodulator floor, absent when no run measured it |
| `irq_suppressed` | interrupt events the chips raised and the firmware's IRQ mask kept out, summed over every node |
| `busy_ms` | how long the chips' detection flags were up, summed over every node |

Airtime, collisions and redundancy are the metrics that answer "is this change
good for the network" rather than "did this message arrive". They are reported
for every arm without being asked for, and `rx_spread` is the number every delta
must beat before it means anything.

The last two come from the chips rather than the channel, and they are where two
firmwares that flood identically differ. The **Results** table shows them
straight after **delivered**, as **IRQ suppressed**, a cost where fewer is
better, and **busy time**, in seconds and without a colour, because more busy time is a firmware seeing more of the
traffic that is really there. Each is averaged over the seeds whose chips
counted it. An arm whose chips sent no counters, such as one running emulated
boards, shows a dash in both columns rather than a zero.

![The Results table for MeshCore 1.16.0, 1.17.0 and 1.17.1 over five seeds: delivery identical in every arm, IRQ suppressed down 84.9% in 1.17, busy time up from 236 s to 284 s](images/sweep-chip-counters.png)

**Results** also says in words what the sweep found (`verdict` in
`experiment.results`), and whether the second arm beat the first on every seed
or only on some (`by_seed`). A warning stands over the table where the numbers
do not mean what they look like: one seed, one arm, a run that failed, or seeds
that agree so exactly that a difference has nothing to be compared with
(`warning`).

The setup page says beforehand when runs could not be compared at all, and which
node is the reason. A node on an emulated board is one: the board keeps the
computer's time rather than the run's, so the same seed gives different timings.
Put that node's build back on **This computer** to compare (`experiment.state`,
`not_reproducible_why`).

Every cell of `experiment.export` also carries `chip`: the same counters for
every node, measured from the point the cell starts counting, after the adverts
have settled.

Every run and every arm summary also carries `builds`: the firmware each role
actually ran, as `{role, version, file, bytes}`. A sweep exists to compare
builds, and a delta means nothing unless the arms ran what they claimed, so the
record says which build each one was. Two arms that come back identical are then
a real result rather than two arms that never switched, and the `file` and its
size tell two builds under one label apart: `local-main` is rebuilt in place,
and two runs a week apart are not the same binary.

## Finding where a mesh stops keeping up

A load sweep has one companion send faster and faster, with every node on its
real firmware, and counts how many nodes each message reached.

1. Open Full, Compare, **Load sweep**.
2. Pick the companion that sends.
3. Press **Run** (`sweep.run`, with `node`). **Stop** ends it early.

![The load sweep: each message reached 5.5 nodes when one was sent every 4 s, and 1.9 when one was sent every 500 ms](images/load-sweep.png)

The companion sends every 4 s, 2 s, 1 s and 500 ms, for 30 seconds each, over
three seeds: twelve runs. A bar is how many nodes each message reached, as the
average of its three runs, and the line under it reaches from the lowest to the
highest. Bars of one length are a mesh that keeps up. The sentence above them
names the first rate at which a message reaches over 15% fewer nodes than at the
gentlest. Point at a bar for the messages sent and the deliveries behind it.
`sweep.results` gives the same figures, with every run's own count.

[When does a mesh get too busy?](tutorial-busy-mesh.html) walks through one.

It refuses where no companion is on the network, for a node that is not a
companion, and while an experiment is using the network. With an emulated board
on the network each of the twelve runs takes 100 seconds.

## Designing one that survives scrutiny

**Put a control in the matrix.** Two arms the firmware guarantees are identical
are a free reproducibility check. Build the same source from two branches, label
them differently, and run both. If they disagree, stop: nothing else measured
that day means anything, and finding that out in the first ten minutes is much
cheaper than finding it out at the end.

**Pre-register the metrics and the seeds.** Write down what you will measure and
on which seeds *before* running. A result fished out afterwards from twelve
columns is not a result.

**Know your measurement floor, and know what it applies to.** On this simulator,
reach under contention from around eight simultaneous senders moves by ±20%
between runs of the same configuration. That is a property of the contention,
not of the simulator, and it does **not** transfer to every metric. In a
one-originator flood the transmission count has been observed identical across
eight seeds, while receptions on the same runs varied by ±17%. Measure the
control's own spread and quote *that*.

**Storage is isolated per arm.** The sweep runs each arm in its own node
storage root, so an arm cannot silently inherit the previous arm's saved
preferences. A run made by hand, outside a sweep, does inherit them: wipe
first, from the [firmware library](firmware-library.html).

## When calculated mode is not enough

- **A collision-level question wants waveform mode.** Whether two specific
  overlapping transmissions capture or collide is decided by arithmetic in
  calculated mode and by a real demodulator in
  [waveform mode](rf-simulation.html). Run both arms in the same mode either
  way; the mode is stamped into every run.
- **An absolute claim that matters wants hardware.** The model is
  [kinder than the air](results.html), so a marginal link a plan depends on
  should be measured on air, and the **Validate** view exists to compare the
  model against what a real network heard.

## Reading a difference honestly

A delta smaller than the control's own spread is not a finding. A delta in one
metric with no story in the others deserves suspicion: fewer transmissions with
*more* receptions is coherent if collisions fell, and incoherent if they did
not.

State what the run did not cover. A single originator says nothing about a mesh
under load from many senders at once; a small network says nothing about
congestion collapse; a lattice says nothing about real terrain.

# MeshBench 3

MeshBench 3 is the workbench in a single window. It starts from a goal rather
than from a panel, keeps every control beside the map, and asks before it
downloads anything a run needs.

![The start screen: six goals, the shipped networks, and the bench behind them](images/v3-start.png)

## Guided and Full

**Guided** opens on the start screen: pick a goal and it walks you through it,
or type what you want into the search box. [Guided](guided.html) has a section
for each of the six goals. **Full** shows every control, and is laid out as a
tool: menus, a toolbar, panels and a timeline.

From Guided, **Full** at the top left changes over. From Full, **Guided** is
the last entry in the list of modes at the top right. Settings, Interface,
**Start in** chooses which one the window opens in.

![Full: the menus and modes along the top, the toolbar under them, the map with its strip, the selected node's properties on the right and the timeline along the foot](images/v3-full.png)

## The Full window

From top to bottom:

| Part | What it holds |
|---|---|
| Bench tabs | the MeshBench mark, which opens the File menu, a tab for each open bench, and **New bench** |
| Menu bar | File, Edit, Network, Run, View, Window and Help |
| Modes | Build, Run, Explain, Compare, Connect, System and Guided, on the right of the menu bar, with the search box beside them |
| Toolbar | an icon for each tool of the mode. Pointing at one names it, and the name of the tool in use is written after the icons |
| Map | the network and nothing else, with its strip along the bottom edge |
| Panel | the properties of what is selected, and the tool in use, each on its own tab |
| Play controls | play, one step, back to the start and the speed, with the firmware count at the right |
| Timeline | a row for each node, with Events, Packet, Log, Nodes, Scoreboard and Checks on tabs beside it |

The search box, or Ctrl+K (⌘K on a Mac), finds every tool, command and setting
by name or by what it does. **Window** in the menu bar lists every tool by its
mode.

### Panels

![A node's properties: Firmware and Node open, values that can be changed in blue, and the Info box at the foot](images/v3-node.png)

The panel follows the selection. Click a node or a link and its properties are
on the first tab; the tool in use stays on the second. With nothing selected
and no tool chosen the panel closes and the map takes the room.

A node's properties are groups that fold: Firmware, Node, Messages on a
companion, Radio, Antenna, Console, Power, Connect and Device. A folded group
says how it stands, such as *22 dBm* beside Radio. Guided shows the same
things as tabs.

A value in the accent colour, blue to begin with, can be changed:

- **Drag** a number left or right to change it.
- **Click** it to type one, and press Enter.
- **Reset**, on the group's heading once something in it has been changed, puts
  the group back to how it was when the node was opened.

The **Info** box at the foot of the panel describes whatever the pointer or the
keyboard is on. Where something cannot be used yet, the panel says how things
stand in a line and has the button that puts it right, such as *Not running*
and **Start**. The console, a companion's messages and **Change many nodes**
have the same **Start**.

**≡**, at the right of the tabs, is the panel's menu: help, its script commands
and **Open in its own window**.

Right-click a control for **Reset**, **Copy as script line** and **Show in
manual**. The script line has the command and the values as they stand, ready
to paste into Python. **Help › Script commands** lists every command by mode.

### The strip under the map

From the left: zoom, and **Fit the network**; a scale bar; a button for each
layer drawn, with **Study area** for the dashed outline of the area being
studied, which starts off; the map style; which nodes are drawn at full strength, the rest
being dimmed; coverage and routes while there are any; **Fast physics** or
**Full chain** (`rf.toggle`); a picture of the map; and the map in its own
window.

Every control runs a verb, which **Copy as script line** gives. A script
reaches the same thing over the control socket.

## Field and Breadboard

A **Field** is a network on a map: real places, terrain, and links worked out
from both. A **Breadboard** is a few nodes on a bench with no map, each pair
of nodes joined by a link whose loss you set. New bench offers both, and up to
four Fields can be open at once, each in its own tab.

A Breadboard opens with every part in view; the zoom figure in the strip
under it shows the whole board again after zooming or moving around. The drawing is
kept with the session, so a window that reloads comes back to the same
board rather than an empty one.

A companion's **Messages** group opens its chat when the companion is running
and nothing else holds its port; **Open** is there if it could not.

**Start from › Clear the bench** takes every part off a Breadboard and leaves
it open, empty; the close button on its tab puts it away. From a script these
are `breadboard.do` with `bench.clear` and `bench.close`. A script that places
nodes with `breadboard.do nodes.place` adds them to the parts already drawn,
and a name already on the bench is refused rather than placed twice.

## What a command answered

![The answer to nodes.list: a table with a row for each node](images/v3-answer.png)

The search box finds every command by name as well as by what it does. Running
one opens its form, and what it answers is shown there: a table where the answer
is a list, with the name first, and lines of text where it is text. **Copy**
takes the whole answer as JSON, the same a script receives, however many rows
are drawn. **Change…** goes back to the form with what was typed, and **Run
again** repeats it. A command that only acts, such as Play, closes its form and
says what it did.

## Adding nodes to the map

Right-click the map and choose **Add a repeater here**, or a companion, a room
server or an observer. It is added where the pointer is, with the next free
name, and selected so its name, height and antenna can be changed. **Network ›
Add a node** puts one in the middle of the map, and **With exact settings…**
there asks for the position, board, height and power first. The verb is
`nodes.place`.

A new node takes the regions of its neighbours and the build most of its kind
run. The first of its kind gets the newest build on this computer.

**New bench**, **Start empty over a place** opens an empty map over a town, a
hill or a region. A place with an outline becomes the study area; a hill, or a
village with none, gives the 12 km square round it.

## Selecting several nodes

![Three nodes selected: the settings they share, and the ground from the first to the last drawn as one chain and marked on the map](images/v3-selected.png)

Click a node, then **Ctrl-click** others to add them, on the map, in **Select and
arrange**, in the timeline or in the list of nodes. Ctrl-clicking one that is
selected takes it out. Cmd does the same on a Mac, and Shift on every system.
Dragging with Shift held selects every node inside the box.

The panel on the right lists the nodes in the order they were picked. **↑** moves
one up the list and **×** takes it out. **Keep**, **Duplicate** and **Remove** act
on all of them.

### Changing them together

What is set under the list is set on every node in it. A value they do not share
reads **Mixed**, and stays as it is on each until another is given.

| Setting | What it does | Verb |
|---|---|---|
| **Build** | puts another build on them, downloading it first where it has to; repeaters, companions and room servers each have their own | `firmware.set` |
| **Regions** | replaces the regions each passes messages on for | `nodes.regions` |
| **Start**, **Restart**, **Stop** | turns them on or off, leaving the rest of the network alone | `node.start`, `node.stop` |
| **Command for all** | types one line at the console of each running repeater and room server; each answers in its own **Console** | `fleet.send` |
| **Preset** | puts them on a community's modem settings | `radio.preset` |
| **Type**, **Height**, **Gain**, **Cable loss** | changes their antennas, and measures the links again once | `nodes.antenna` |

Edit, Undo takes back a change to all of them in one step.

### A measured antenna pattern

The four antenna types are smooth shapes. Many makers publish what they measured
for an antenna as a `.msi` or `.pln` file, often under "antenna pattern" on its
page. To use one, choose **From a file** under **Type** in a node's **Antenna**
settings (`file` in `nodes.antenna`). The node takes the maker's gain and
pattern, and **Points to** and **Tilt down** still turn it. The pattern is kept
in the project, so the file is not needed again.

### Interference

An emitter's panel has **Interference**, for a source that comes and goes:

| Setting | What it does | Verb |
|---|---|---|
| **On for** | how much of the time it is on. At 100% it never stops, and raises the noise around it | `node.emitter` |
| **Each burst** | how long it stays on each time. In homes most last under 60 ms | `node.emitter` |

A burst spoils only the packets it lands on. For the same share of the time,
bursts of about 10 ms spoil the most packets: longer ones are fewer, and much
shorter ones are often repaired.

### Noise floor

**Noise floor**, on a node's radio, is how noisy the place it stands in is. Every
node starts somewhere quiet. Put in the figure the real node reports, which a
MeshCore repeater gives to `stats-radio` on its console. A noisy site hears less
and is heard as well as before, so this is where to look when a real network
works one way and not back. The verb is `node.noise`.

An import from CoreScope fills this in for the site's observers, which report
their own noise floor. With five or more, the other nodes are given the middle
one. The import says how many it knew.

Not every CoreScope site lists its regions. Where one does not, put the names
the network uses in **Region names**, in Import, before reading its traffic. A
region can only be checked against a name, so Import says how many messages
carry one that nobody has named.

### Line of sight

**Line of sight**, under **Between them**, draws the ground from the first node to
the last as one picture, with a mast at each node and a line from each to the
next. With two nodes it is the ground between the two; with more it is a chain,
in the order of the list. It takes up to 24 nodes.

Each line is coloured by how it stands, on the drawing and on the map:

| Colour | What it means |
|---|---|
| Blue | the ground stays clear of the line |
| Yellow | only just clear: less than 60% of the space the signal needs around it is free |
| Red | the ground stands in the way |

The sentence above the drawing says what stops the chain, and where. Pointing at
a place on the drawing gives its heights and marks the same place on the map. The
rows below are the hops, numbered as the list is, each with its distance and the
spare signal in its weaker direction. Pressing one shows both directions and what
would change it.

The drawing follows the nodes: raising a mast, moving a node or changing the order
draws it again. Where no hills are downloaded the drawing is of flat ground and
says so, with **Get the hills** beside it.

**Routes** lists the paths a message could take from the first node to the last,
best first. Pointing at one draws it on the map.

The verbs are `link.chain`, `link.chain_result` and `plan.routes`.

## Saving, undoing and getting work back

**Save** is in the File menu, and a dot on the tab marks a network
with unsaved changes. **Save a copy…** (`project.copy`) writes the network to a
file anywhere on the computer, to send to somebody or keep with your code, and
leaves the open one as it was. A save that fails says why and offers **Save it somewhere
else**.

A saved network holds the whole study: the nodes and their settings, the study
area, the scheduled messages, the checks, the seed, the frequency and the
excess path loss (`project.save`, `project.open`). The same file, seed and
firmware give the same run on another computer, with two things to match first.
What nodes remember is not in the file, so put them all back to factory with
**What nodes remember** in Settings, Simulation (`firmware.wipe`).
Buildings are a setting of the computer, so have them loaded on both or on
neither (`rf.environment`). A network with an emulated board does not repeat exactly on
any computer.

### Undo, redo and duplicate

![The Edit menu, naming the change that Undo takes back](images/v3-undo.png)

**Edit › Undo** takes back the last change to the network or the bench, and
names it: *Undo move*, *Undo duplicate*. **Redo** puts it back.

| keys | what they do |
|---|---|
| Ctrl Z | undo (`edit.undo`) |
| Ctrl Shift Z, or Ctrl Y | redo (`edit.redo`) |
| Ctrl D | duplicate what is selected (`nodes.duplicate`) |
| Delete | remove what is selected |

On a Mac they use Command. Fifty changes are kept, and opening another network
starts afresh. In a text box the same keys undo the typing.

What undo covers is what the bench is: its nodes and their settings, measured
losses, scheduled messages and checks, and a script's changes to them. It does
not cover what the run did. The clock is not turned back, and a node brought
back starts its firmware again. Going back to an earlier moment of the run is
what Run, **Checkpoints** is for: **Keep** holds the network and its clock as
they stand, and **Go back** replays the run to that moment (`session.checkpoint`,
`session.restore`).

Moving a node, or changing its antenna, radio or board, measures its links again.
A coverage drawn from that node is drawn again with it.

**Duplicate** puts another node beside the first, with the same board, build,
antenna and settings. It has the next free name and an identity of its own.
On the Breadboard it has the same links too, and an instrument can be
duplicated from its right-click menu.

Starting a run again, saving over another network, and **Wipe** on a node, ask
first.

![The question at the start: bring back your last work?](images/v3-recover.png)

What is not saved is kept every few seconds. If MeshBench stops without
closing, the next start offers it: **Bring it back** opens it, still unsaved,
**Not now** offers it again next time, and **Discard it** lets it go.

## When something goes wrong

A failure stays in a strip along the foot of the window until it is closed. With more than one, the newest shows and **2 more** opens the rest. Each says what happened, and
where there is a way on, has the button for it. The ones met most often:

| It says | What to do |
|---|---|
| *lat is 560, which is outside -90 to 90*, and the same for a power, height or gain | correct the value; nothing was changed |
| *a node needs a name*, or *there is already a node called …* | type another name |
| *it is cut short: 310 of its 512 blocks are here, so download it again* | the firmware file did not arrive whole |
| *… is damaged and cannot be read*, or *stops part way through* | the saved network was cut short when it was copied; use another copy |
| *the defaults are in use, and the old file is kept as …* | the settings could not be read; nothing is lost |
| *settings not saved, so this will be forgotten when MeshBench closes* | make room on the disk, or make the settings folder writable |
| *port 5000 is not free on this computer* | choose another, or leave it out to have one picked. A port is refused when another program has it for this computer alone, too: an app here would reach that program and not the node |
| *a node called … is already running in another MeshBench window* | stop it there, or close that window. Two copies of one node would share its saved files |
| *renode is in use by a running board, so it was left as it is* | stop the boards that use it, then try again |
| *the board stopped or restarted, which ends its Bluetooth connection* | connect again once it is running |
| *no node is running firmware, so there is nothing to send to* | **Start**, in the same panel, or press **Play** |
| *no town or area called … was found* | check the spelling, or try a bigger place nearby |
| *The background map cannot be reached* | nothing, unless the map is wanted: nodes, links and results do not need it. **Try again** fetches it |
| *Map squares missing* | nothing, unless those squares are wanted: each was asked for five times, and shows a coarser picture or none. **Try again** asks for them once more |
| *MeshBench is not allowed to write in …*, or *there is no folder … to save it in* | save it somewhere else |
| *the disk … is on is full* | make some room, or save it somewhere else |
| *… did not start within 90 seconds* | **Start them again**, or **Show me why** |
| *Nobody sends yet, so a run would measure nothing* | add a companion under **Who sends** |

A setting typed at a console that the firmware holds in memory only, such as a
region, is listed on the node as **not saved**, with **Save on the node**. On a
Breadboard, **Add to its start-up script** types it at every start.

Topographic and satellite tiles, and the heights the hills are drawn from, are kept
on the computer once fetched, so ground already looked at draws with no network. A
kept tile is asked for again after a month. **Settings > Resources** has their
size, under **map tiles**, and removes them. The Dark map needs the network for
ground it has not shown lately.

## Running a node on a real board

On a Breadboard, a node runs either on this computer, as MeshCore built for
it, or on a real board, emulated: the published image for that board, with its
own screen, buttons and LEDs. Choose the board by clicking
**Build** in the node's Firmware group, or drag one from **Boards** onto the
bench.

### Parts

![The parts tree searched for heltec: every Heltec board, under its processor](images/v3-every-board.png)

The parts are a tree of folding groups down the left: Nodes, Boards, Power,
Instruments, Phone app, Layouts and Saved boards. Type in the search box to
find one by name, maker or processor. Drag a part onto the bench, or click it
to place it. A layout or a saved board replaces what is on the bench. The panel
on the right stays closed until a part is selected.

**Boards** has the Heltec V3, the T-Deck and the SenseCAP Solar first, then
every other board MeshBench can emulate, under ESP32 boards and nRF52 boards.
Pointing at one says which roles have a published build for it, such as
*repeater · companion*. It is placed in the first role it has a build for,
running on that board. A board with no build found yet says *no build found
yet*; Firmware › Sources can look further. *List of builds not read yet* means
the list has not arrived, for want of the internet or because GitHub refused.
The list is the session's own, `board.profiles`.

Two emulated boards run at a time. A third moves the earliest of the others
back to this computer and says so, because each board is a whole emulator
running at about real time.

The build it runs is the newest one already on this computer for that board
and role; with none, the newest official release, which is offered as a
download. A companion runs its USB build where there is one on this computer.
**Build** lists the Bluetooth build beside it, as in *v1.19.0, Bluetooth*, and
offers whichever of the two is not downloaded yet. The Bluetooth build answers
nothing until the workbench is [connected to
it](app-development.html#a-board-x27-s-own-bluetooth). Templates and saved boards that name a
board ask the same way, so a T-Deck template offers the T-Deck image rather
than running on this computer. Declined, the node stays on this computer and
says so. A board with no published build for the role is refused with "no
published companion build for LilyGo TDeck yet". While the list of published
builds is still arriving, in the first seconds after starting, the board waits
for it. When GitHub
refuses or does not answer, "the list of published board images could not be
fetched", with the list kept from the last time it arrived used in its place.
The verb is `firmware.pick`, which refuses with a code a script can act on:
`conflict` while the list is arriving, `unavailable` when it could not be
fetched, `not_found` when nothing is published.

Every board with a screen draws it beside its node on the bench: the board's
own display, read from the emulator a couple of times a second. The T-Deck and
the Heltec V3 sit in their own cases; any other board sits in a plain bezel
named after it. Until the board is running, the screen says why it is blank,
such as "Board not started" or "Running on this computer, not its board".
Right-click the node and choose Hide the device to put it away.

A running board is worked where it is drawn: click its buttons, click or drag on
a touch screen, and type where it has a keyboard. A board plugged into this
computer over USB has its port, such as `/dev/ttyACM0` or `COM7`, on a tag beside
it.

### Focus on one device

![A Heltec V3 in focus: its screen, its output, its USB port and debugger, and its readings](images/v3-focus.png)

**Focus on** and the node's name, in the strip under the bench, fills the bench
with that one device. So does **Focus on it** in the node's right-click menu. The
rest of the bench keeps running.

| Part | What it has |
|---|---|
| Along the top | a list to change device, the board and build, whether it is running, its USB port, and **Reset**, **Stop** or **Start** |
| Screen | the display, as large as fits without scrolling, with the board's buttons, touch and keyboard |
| **Console** and **Output** | commands to the firmware, and what it prints. **Save…** writes all of it to a file (`node.output_save`) |
| **USB port** | **Give it a USB port**, then **Plug it in**, for [uploads and a serial monitor](usb-bluetooth.html#a-board-on-the-breadboard) |
| **Debugger** | [letting a debugger attach](firmware-development.html#attaching-a-debugger), and the settings an editor needs |
| Readings | everything the device reports, as `node.channels` gives it |

**← Whole bench** or Escape goes back. A node built for this computer has no
screen and no port to upload to, and the USB section says so: "Choose a board
under Runs on to have both". An observer runs no firmware and cannot be put in
focus.

A node on the map has the same view: **Focus** in its properties, or **Focus on
it** in its right-click menu. **Whole map**, or Escape, goes back.

## Boot settings

![Settings, Boot settings: what every node is told when it starts](images/v3-boot.png)

A node is told a few things each time it starts, as somebody setting one up by
hand would type them. Settings, **Boot settings** says what (`provisioning.set`):
its name, position and clock; the network's radio settings; a region named after the study area, and whether to
send under it; how far its adverts are passed on and how often it sends one; the
size of the path hash; loop detection;
listening before sending; and any commands of your own, one a line. What one
node will be told is in its Device group (`node.provisioning`).

**Tell it the network's radio settings** puts each node on the network's
frequency, bandwidth, spreading factor and coding rate. With it off, a node
starts on whatever its build or its saved settings say. A published companion
image on a board is not told: the app that connects to it sets its radio. The
run always follows what each radio is set to, and the Radio group says where a
node differs from the network.

A change is for the next start. **Send to them now** gives the same list to the
nodes already running (`provisioning.apply`). Builds that are not MeshCore are
left out, since the commands are MeshCore's.

**Spread of starts** (`stagger_ms`) is the time node starts are spread over, 8
seconds unless changed and up to 120. At 0 they all start at once, and their
first adverts collide more often than they would in real life.

Other settings of the same kind are in Simulation and in Map and ground:

- **Boards nobody has seen start** (`sim.unverified_wiring`) lets a board run
  whose wiring has not been checked against a firmware that boots. It is held
  back otherwise, because one that stays silent looks the same as a fault in the
  firmware.
- **What nodes remember** (`firmware.wipe`) starts every node from new: names,
  keys, contacts, passwords and storage cards, in every network and breadboard
  on the computer. It asks first, cannot be undone, and is refused while any
  node runs, since a running node writes its settings back.
- **Where terrain is kept** (`terrain.cache_dir`) moves the downloaded ground to
  another folder or drive.

## Boards in step

**Boards in step**, at the right of the play controls, holds every emulated nRF52 board to the
run's clock: the board's processor runs one millisecond of its own time for
each millisecond of the run, and waits when it is ahead. Its timing and its
measured power are then the run's, at whatever speed the slowest board
manages. **Boards free running** lets each board run on this computer's clock
instead: quicker, but a busy computer holds the boards back against the
radio, and their timing and power cannot be trusted. A board changes when it
next starts. The verb is `emu.lockstep`.

### ESP32 clock

![Settings, Simulation: ESP32 clock, with the Info box describing it](images/v3-esp32-clock.png)

An ESP32 board in step runs at about 0.4 times real time. MeshCore's ESP32
build never sleeps, so the emulator executes every instruction of every
millisecond. **Settings › Simulation › ESP32 clock › Half speed** runs it at 125
million instructions a second instead of 250, which takes about half as long:
a Heltec V3 runs at about 0.7 times real time. The choice is remembered, and
a board picks it up when it next starts. The verb is `emu.esp32_half_speed`.

Power stays measured: the CPU's share is counted against the rate the board
ran at, so a chip busy throughout reads as busy throughout at either speed.
What half speed changes is the firmware's own work. Signing a packet, or
anything else the processor computes, takes twice as long as on the real
chip, so a timing that depends on it is not the real board's. Boards on
Renode and boards running free are not affected.

## How much of a run is kept

A run keeps its newest 2 million events in memory, about 1 GB, or a day of a busy
network of 56 nodes. After that the oldest go. Counts, scores and checks still
cover the whole run, but a packet older than what is kept can no longer be opened.
**Settings › Simulation › Run history** changes how many are kept, and **All of
them** never lets any go. The verb is `events.keep`. Experiments always keep every
event.

## Instruments on the Breadboard

![A Breadboard with a battery, an airtime meter, a data recorder, a traffic generator and a signal scope wired up](images/v3-instruments.png)

Instruments sit on the bench beside the nodes and are wired to one by a
jumper. Drag one from Instruments onto the bench near a node, or right-click a
node and choose one. Drag a jumper's socket to another node to move it, or off
into space to unplug it. Every figure an instrument shows is the session's,
the same one a script reads.

| Instrument | Shows | Verb |
|---|---|---|
| Battery | Charge, voltage, mAh used and time left. Its settings choose the chemistry, the cells fitted and their capacity | `node.power` |
| Solar panel | Watts from measured sun at a place, by its tilt and facing, on the day the [bench clock](#the-bench-clock) says. A date later than the weather archive has the same day of its last whole year | `node.power` |
| USB | An adapter, a power bank or a computer; a node on USB never goes flat | `node.power` |
| Current meter | What the node drew over its last ten seconds | `node.channels` |
| Airtime | The share of the run spent transmitting, against the 10% limit | `node.channels` |
| Signal scope | The signal-to-noise ratio of each of the last frames the node heard. A frame it did not decode is red; hovering over a bar says who sent it and why it was lost | `node.heard` |
| Data recorder | Any of the node's channels over time; see below | `node.channels` |
| Traffic generator | Flies a recorded day of frames into the repeaters wired to it, between two times of day. **From** also sets the bench clock's time of day. The card draws the day's frames by hour and the three commonest packet types | `replay.frames`, `replay.status` |

A traffic generator needs a recorded day. It comes from one of two places:

- **A CSV** with `timestamp` and `raw_packet` columns, the shape openHop's
  repeater database exports. **Choose a CSV…** picks one.
- **A day from CoreScope.** Open **Or a day from CoreScope** in the
  generator's settings, give the deployment's address and press **List
  observers**. Pick the observer whose day to fly and the UTC day, then
  **Fetch this day**. Every frame that observer heard that day is fetched, at
  the moment it heard it and on the path it heard it by, because a repeater
  fed the day answers to the path. The button counts the packets read while
  it works: a busy observer's day is tens of megabytes and can take a minute
  or more. The day is kept on this computer, so a finished day is fetched
  only once; today's is fetched again, since it is still being heard. The
  verbs are `replay.observers`, `replay.fetch` and `replay.source`.

A file with no frames in the chosen window is refused, and so is a day that
has not happened yet or an observer the deployment does not list. A day the
observer heard nothing on says so rather than playing silence.

### Low battery and switching off

![Two repeaters on batteries: the one at 4% is dimmed and labelled switched off by its firmware](images/v3-low-battery.png)

Firmware can protect a battery by refusing to start on a low one: it switches
the board off until the battery recovers. Two settings on a battery let you
see that happen on an emulated nRF52 board:

- **Set charge, %** puts the battery at that charge, now. The voltage follows
  from the chemistry, and the board's own meter reads it.
- **Console cable in** is the USB lead to your computer. Untick it and the
  board has only its battery, as it would on a mast. The console says nothing
  while it is out, because it runs over that lead.

A board that has switched itself off is dimmed on the bench and labelled
*switched off by its firmware*. It starts again when what it is waiting for
happens: the battery recovers, USB goes in, or its button is pressed. Which of
those work is up to the firmware.

Most firmware checks the battery only as it starts, so a battery that runs down
while the board is running changes nothing until the board restarts. Fitting a
battery to a board with the cable out starts it afresh.

In a script, `node.power` takes `charge_pct` and `console_cable` (`in` or
`out`), and answers `switched_off`.

### Going flat

A node on a battery with nothing left goes off the air, as the real board
would: its firmware stops, the battery card reads **flat, firmware off** and
the status line says the power ran out. It starts again once the pack is back
to 20%, from the sun or USB, so a node at the cut-off does not flicker on and
off. A node with no battery comes back as soon as it has power. This follows
the run's own clock, so a script sees the same: `node.power` answers `flat`,
and `off_flat` while a node is down for that reason.

A node stopped by hand stays off the same way. Neither comes back when Play
starts the rest of the bench, and neither hears anything while it is off. The
bench dims it and labels it *off: stopped, or out of power*. **Start** on the
node brings it back. `firmware.state` counts such nodes as `held`, and
`node.stop` and `node.start` are the verbs.

### A year on solar

![A year on solar in the comparison: each repeater's measured draw, flat days, lowest charge and the daily low through the year](images/v3-year-on-solar.png)

The comparison pop-up on a Breadboard that compares two repeaters has **A year
on solar**. Once the run has played for a minute, **Run the year for both**
carries what each repeater drew in the run through a whole year of measured
sunshine for its square, on its own battery and panel. Each one gets its
average draw, the days it runs flat and its lowest charge with the date, and
the chart shows the lowest charge of each day; point at it for a day's
figures. Only the firmware differs, so the gap is the firmware's.

The year starts on the charge the year before it ended on, not on a full pack:
a site that runs down through the autumn meets January short of full, and that
is when it goes flat. A node that has run less than a minute is refused with
"… has not run long enough to measure what it draws: play at least a minute
first". The verb is `power.year`, which answers `draw_ma` and `measured_by`.

![A year at one node on the map: lowest charge, days flat, and the weather used](images/v3-year-at-node.png)

A node on the map has the same study for itself. Select it, open **Power** and
press **Run the year** under **A year at this node**. The first line says
whether it lasts the year, or on how many days it goes flat. It runs at the
current the run measured for the node, and **Drawing** says whether that came
from an emulated board's own hardware or from its airtime. Changing the battery
or the panel runs the year again. A node that has run less than a minute is
refused in the same words as above, and **Run at that** beside the message uses
a share of the time spent sending instead. The first time, it fetches the
measured sunshine for the node's place, which needs a connection. The verb is
`power.year`; `node.power` is what fetches the weather.
[Will my solar repeater last the winter?](tutorial-solar.html) goes through it.

The line under the chart names the weather used:

- **Measured sunshine**, one real year for the node's place, from Open-Meteo.
- **Average months for central Scotland**, 2005 to 2023, when the measured year
  could not be fetched. A node far from there needs the measured year.

With the average months, the light on a south-facing panel is within 8% of the
European Commission's PVGIS in every month. The battery comes out a little
kinder than PVGIS has it: a 10 W panel on a 60 Wh battery, drawing 6 Wh a day,
is flat on 2.5% of January days here and 4.9% there. Shade from hills and trees,
and snow on the panel, are not counted, so take the answer as a best case and
leave some room.

## The data recorder

![The data recorder: a relay's current by part, stacked, with every channel the node publishes listed on the left](images/v3-recorder.png)

The recorder charts any reading a node publishes, over the run's time.

1. Right-click a node and choose **Record its data**, or wire a recorder to it.
   Wire it to more nodes to record them side by side.
2. Click the recorder. Its window fills the bench.
3. Tick the channels to chart, or choose a set from **Start from**: Current,
   Power breakdown, Battery and solar, Traffic, Why packets were lost,
   Processor and radio, or Memory and storage.
4. Press Play. The recorder takes a reading each second of the window while
   the run plays. **Last 10 min** sets how much is shown; **Pause** stops
   recording, and **Clear** starts again.
5. **Save PNG** writes the chart with its title and key. **Save CSV** writes
   every reading.

Every channel is recorded from the start, ticked or not: a tick decides what is
drawn and saved, so a channel ticked later shows its past too.

Channels of the same unit share a chart. With **Stack** ticked, a node's
current is drawn as the parts it is made of: transmitting, receiving, the radio
idle, the processor running and asleep, and the board itself. Each part keeps
its colour on every node. A figure marked **≈** is an estimate.

What a node publishes:

- **Power:** current now and on average, per day, milliwatts and the energy
  and charge used since the run began, split by part.
- **Battery and solar:** charge, voltage, current in or out, used, charged and
  time left; panel watts and milliamps, sun height and what the panel charged.
- **Traffic:** packets sent and heard, rates per minute, airtime, and how many
  receptions reached a node for the first time or again.
- **Reception:** frames decoded and lost, the last SNR, and losses by cause:
  collision, interference, transmitting at the time, already receiving
  another, too weak, or other.
- **Firmware:** its state, how it drives the radio (interrupt reads, busy
  waits), the radio's power, frequency, spreading factor, bandwidth, coding
  rate and gain, and its clock against the run's.

A node on this computer is priced from its airtime against datasheet figures,
marked ≈. An emulated board is measured instead: its radio's time in each
state and the instructions its processor executed, priced from the
manufacturers' datasheets. It also publishes **CPU busy** and **CPU asleep**,
instructions per second, the radio's share of time receiving, transmitting,
checking the channel, in standby and asleep, its wakes, its regulator, and
**RAM used**: the data RAM the firmware has written since boot, a high-water
mark, so memory it later freed stays counted.

An emulated board also publishes how full its persistent stores are: the
filesystem in its flash, a separate flash chip where the board has one, the
ESP32's settings store, and the card in its slot. Each is read from the copy
the emulator keeps, in kB and as a share of its size. SPIFFS, on an ESP32, is
counted by the pages it holds live; the others by the blocks written, so a
deleted file keeps its blocks until the filesystem reuses them. **Flash wear**
is how much of its rated life each flash chip has used; see [How flash
behaves](emulation.html#how-flash-behaves).

The verb is `node.channels`, which answers every channel with its label, unit
and value now.

## When something has not been downloaded

A run can need things that are fetched once and kept: a build for this
computer, a board's published image, the emulator a board runs in, and for an
nRF52 board, the Nordic SoftDevice its image is built on top of.

![The notice when a board's image is not on this computer yet](images/v3-needs.png)

Before anything is fetched, a notice names what is missing, its size where
that is known, and which nodes wait on it:

1. Press Play, start a node, or choose a board for one.
2. If something is missing, the notice lists it. **Download** (or **Download
   and play**, or **Download and start**) fetches it, then carries on. **Not now** changes nothing: a node
   whose board image was declined stays on this computer.
3. Each piece shows how far it has got: *Finding it in the release…* while
   MeshBench looks the file up on GitHub, then a bar in kB once its size is
   known.
4. A piece that is only known once another lands, such as the SoftDevice under
   a fresh nRF52 image, joins the list and is fetched too.

On a Breadboard that is already playing, a part waits by itself: it is offered
what it needs, one notice after another, and starts when everything has landed.
Adding a part takes the run back to the beginning, and the parts already there
run on meanwhile. A network on the
Field pauses instead, because a run with a node missing answers a question about
a different network.

The chip beside the clock turns amber and counts the nodes missing a build
before anything is played. Click it for the versions they want, each with its
own **Download**, or a build already here to use instead (`firmware.needed`).

![Three pieces for an nRF52 board, the emulator part-way through its 59.5 MB](images/v3-needs-progress.png)

If a download fails, its row says why in plain words and the notice offers
**Try again**. The reasons it gives:

| It says | What happened |
|---|---|
| the connection dropped part-way through; trying again usually works | the file stopped arriving |
| this computer could not reach GitHub; is it offline? | no network, or a slow or broken one |
| this network's proxy will not connect to GitHub | an office or school network does not allow it; whoever runs the network can |
| this computer could not reach this network's proxy; is it offline? | the proxy this computer is set to use is not answering |
| something other than GitHub answered; does this network have a sign-in page? | a hotel or office network is waiting for somebody to sign in |
| GitHub is limiting how often this computer may ask | too many requests from this address; what is already downloaded keeps working, and it lets more through within the hour |
| this computer's disk is full; make some room and try again | the file did not fit |

The **Download** buttons in Settings › Firmware, in the firmware chip's list and
under a Breadboard node's board show the same bar and the same reasons.

A build that is published nowhere, such as somebody's own build named in a
network they sent, never arrives. The notice says it is not published for this
computer, and **Use …, already here** puts the waiting nodes on the newest build
of that kind this computer has, then carries on. The verb is
`node.set_firmware_only`.

**Stop waiting** closes the notice and leaves the downloads running; they are
listed in Events and jobs. The verb behind the notice is `run.needs`, which
answers each missing piece with the verb that fetches it.

### A board that needs an emulator first

![A Breadboard node's board list: Heltec t114 marked Needs Renode first](images/v3-needs-renode.png)

Each board in a node's board list says when the emulator it runs in is not on
this computer: **Needs Renode first** for an nRF52 board, or the same for
QEMU on an ESP32. Picking it still works, and the notice above lists the
emulator with the board's image. The board's row in `board.profiles` carries
the same thing as `missing_tools`.

An nRF52 board also needs the peripheral models MeshBench ships beside the
binary, in `renode-support`. A board whose models cannot be found does not
start, and says *the Renode support files (the radio chip model and the
board's peripherals) are not in* the folder it looked in. `MESHBENCH_RENODE_SUPPORT` points at another copy.

## Where firmware comes from

![Settings, Firmware, Sources: each source, how many builds it has and how many run here](images/v3-sources.png)

Settings › Firmware › **Sources** lists where builds come from: MeshCore's own
releases, the builds for this computer, five projects (jhuebert, EasySkyMesh,
wadamesh, ZephCore and mesh-rs) and any you add.

1. Press **Check for new releases**, or **Check** beside one source. MeshBench
   asks GitHub, or for mesh-rs its own site, what each one has published; it asks at no other time. A folder
   needs no check, because it is read each time it is shown.
2. Press **See builds** beside a source for its builds alone, or **Builds** for
   every source's together, then choose a device down the side.
   [The firmware library](firmware-library.html#finding-a-build) has the
   filters.
3. Press **Download**. The file is held to the checksum its publisher gives
   and put in the library.
4. Press **Use on…** to put it on nodes, choose it for a node under Runs on, or
   pick it from a Breadboard part's build list.

A build only real hardware can run says *Real hardware only*, and why on
hover: *an over-the-air update package, not a whole image*; *an nRF52 board
runs its .uf2 image here*; *the application alone, without the bootloader it
needs to start*; or that the board is not emulated yet.

**Add a source…** takes a GitHub owner/name, such as `someone/MeshCore`, or a
folder of builds. A PlatformIO checkout works as it is: its `.pio/build`
folders are read by environment name. What it refuses:

| It says | What happened |
|---|---|
| … is neither a GitHub owner/name nor a folder on this computer | the text is not `owner/name` and no such folder exists |
| … is a file: import a single build from the firmware library instead | one file is an import, not a source |
| … is already a source, as … | it is on the list under that name |
| … comes with MeshBench and stays on the list | the listed sources cannot be removed |
| GitHub has no repository called …, or it is private | the check found nothing there |
| GitHub is limiting how often this computer may ask; try again within the hour | the unsigned allowance is used up; set `GITHUB_TOKEN` to raise it |
| … runs only on real hardware: … | a flash-only build cannot be fetched into the library |

The verbs are `firmware.sources`, `firmware.sources.check`,
`firmware.source.add`, `firmware.source.remove`, `firmware.shelf`,
`firmware.builds` and `firmware.source.fetch`.

### Older releases, and release names

A build list shows the releases a node is likely to want. **Show older
releases** under **Change build** lists the rest (`firmware.choices` with
`older`). A release can be named either way MeshCore tags it: `v1.9.0` and
`repeater-v1.9.0` find the same build.

### Testing a branch or pull request

![Test a branch or pull request: the repository, the branch, and what to put it on](images/v3-test-branch.png)

To run somebody's change before it is released:

1. On a Breadboard, open **Start from** and choose **Test a branch or PR…**.
2. Give the **Repository**: a GitHub owner/name, a URL, or a MeshCore
   checkout on this computer. It starts as `meshcore-dev/MeshCore`.
3. Give the **Branch**, or a pull request as `#123`.
4. Choose what to put it on: every repeater on this bench, or a new chain of
   five repeaters. **Build the companion too** builds the companion role as
   well and puts it on the companions.
5. Press **Fetch and build**. MeshBench fetches that one commit into its
   firmware cache, builds it for this computer, and when the build is done,
   restarts the chosen nodes on it. A build takes a minute or two. The
   dialog stays open, *Starting … nodes on …*, until each node runs the new
   build, so what is done next meets the build under test; a node that has
   not started on it within two minutes is named.

Nothing has to be installed first. The first build downloads **Build tools**, a
compiler with everything it needs, 50 to 100 MB depending on the system; the
dialog gives the size beforehand. A branch on GitHub is fetched without git. **Build tools** in
Settings > Resources removes them again.

A ref that cannot be fetched says so, with the reason. A build that fails shows the last lines of the build, with **Copy
full log** for the whole of it. The verb is `firmware.build_ref`, given `ref`
and `repo`.

### When a build fails

A failed build keeps its job in Events and jobs, marked failed, with the
reason. Where the compiler stopped at a line, the reason names it, as in
*src/Mesh.cpp, line 742, does not compile*. `firmware.build_result` answers the last build: `ok`, the `reason`,
the last lines as `tail`, and with `full`, the whole log as `text`. While a
build is running it answers `pending`.

### When a board keeps crashing

![Heltec has crashed 29 times, the panic line, what it means, and the button that fixes it](images/node-crash.png)

A board that crashes restarts by itself, so from outside it can look as if it
is running. MeshBench reads each emulated board's console as it goes past, and
the node's **Firmware** group says when it has panicked or failed an assertion: how
many times, and the line the board printed, such as
`Guru Meditation Error: Core 0 panic'ed (Coprocessor exception).` The
board's **Console** has the whole report, with the backtrace.

A release build often has its log turned off, and prints nothing when it stops.
Where an ESP32 board restarts three times in a row with less than a minute
between, the group says **has restarted itself** and how
often. An nRF52 board prints nothing at a start either, so one that restarts in
silence is not noticed.

It offers **Go back to** the build the
node ran before (`node.previous_firmware`), where there was one, and **Copy the
report**, which has the panic line and the console's last lines.

The node rows from `nodes.stats` carry the same `crash` field.

### A build for a Linux board

![A build's details in the firmware library, Linux program ticked: its arguments, the SPI device, GPIO chip and the four radio lines](images/v3-linux-build.png)

A program built for a Linux board with an SX1262 on spidev, such as MeshCore's
Linux port, runs as it is: MeshBench answers its radio and its clock, and it
takes part in a run beside every other node. A Linux computer runs it
directly; Windows and macOS run it in a small Linux virtual machine (see
*On Windows and macOS* below).

1. In Settings › Firmware, import the program as a build for this computer
   (no board).
2. Click it in the library to open its details, and tick **Linux program**.
   On Windows and macOS a program built for Linux arrives with it ticked.
   The fields fill in from the first preset; **Start from** offers the others.
3. Check **Arguments**, the program's command line. Names in braces are filled
   in for each node: `{data}` is the node's own directory, `{freq_mhz}`,
   `{sf}`, `{bw_khz}` and `{cr}` its radio (`{cr}` is the denominator, 5 for
   4/5), and `{spidev}`, `{gpiochip}`, `{dio1}`, `{busy}`, `{nss}` and `{reset}`
   the wiring below. **Environment** takes extra `KEY=value` lines.
4. Set **SPI device** and **GPIO chip** to the paths the program opens, and
   **DIO1**, **BUSY**, **NSS** and **RESET** to the lines it drives the radio
   on, then press **Save**. *Runs as* now says *this computer, as a Linux
   board*, or *a Linux VM on this computer* on Windows and macOS.
5. Choose it for a node under Runs on, as any other build. Where one node is
   wired differently, its own arguments and lines are set on the node, on the map
   or on a Breadboard, and are saved with it.

Untick **Linux program** to make it an ordinary build for this computer again.
The same setting is `firmware.update` with `linux`, and `firmware.details`
answers it along with the presets. What it refuses:

| It says | What happened |
|---|---|
| DIO1, BUSY, NSS and RESET need four different lines, none negative | two of the radio's lines share a number |
| a Linux build needs the spidev and gpiochip paths it opens | a path is empty |
| … is an image for a board, not a program for this computer, so it cannot be started as a Linux build | the build is for an emulated board |
| a Linux build needs libmeshbench-preload.so, which comes with the chip model; fetch it under Setup | the chip model on this computer predates the library |

#### On Windows and macOS

![Setup's two rows for the Linux VM: its emulator, and the image, downloaded](images/v3-linux-vm-setup.png)

![A Linux build's details on Windows or macOS: Runs as reads a Linux VM on this computer](images/v3-linux-vm-build.png)

Windows and macOS cannot run a program built for Linux, so MeshBench starts a
small Linux virtual machine for the bench the first time a Linux node needs
one, and runs every Linux node in it. The program is the same, and so is its
traffic: a run in the VM sends and hears at the same instants as the same run
on a Linux computer. It is slower, most of all on a Mac, which has to emulate
the guest's processor rather than run it.

It needs two parts, both listed under Settings › This computer, where Setup
marks them needed while a node on the bench runs a Linux build:

1. **qemu-system-x86_64**, the emulator the VM runs in. The bundled installers
   carry it; after the compact one, Setup downloads it. On Windows it uses the
   Windows hypervisor where Hyper-V is turned on, and runs without it, more
   slowly, where it is not.
2. **linux-vm**, the VM's image, which is always a download. It is put together on this computer from
   Ubuntu 26.04's own kernel and C library packages and the chip model's
   preload library, so the program finds a recent C library whichever
   distribution it was built on.

Press **Download** on whichever is missing. Once both are here, *linux-preload* in the same
list reads ready, and a Linux node starts as any other. `resource.fetch` with
`kind: "toolchain"` does the same from a script, and `firmware.details`
answers `linux_runs_in` with where such a build runs here.

What it says when something is missing:

| It says | What happened |
|---|---|
| qemu-system-x86_64 is not on this machine, and a build for a Linux board cannot start on this computer without it | the emulator has not been downloaded |
| linux-vm is not on this machine, and a build for a Linux board cannot start on this computer without it | the image has not been downloaded |
| no x86_64 emulator is published for Intel Macs | this is an Intel Mac |

#### One node wired differently

![A node's Device controls, Own wiring ticked: its own SPI device and radio lines](images/v3-node-linux.png)

Two of one program on different radio hats need different SPI devices and
lines. A node running a Linux build has **Linux wiring** in its
Device group (and the same control under Runs on, on the Breadboard):

1. Tick **Own wiring**. The fields start from the build's.
2. Change what differs for this node and press **Save**. It takes effect at
   the node's next start, and a saved bench keeps it.

Untick it to go back to the build's. The verb is `node.linux`, which also
answers which of the two the node starts with. It refuses *… is not a Linux
program: tick Linux program in that build's details first* for a node whose
build is an ordinary one.

## Changing a node's build

Changing a node's build stops it and starts the new one. What that does to
anything connected to it:

- **The app link reopens by itself.** A companion's Messages stay open
  across the change. Until the new firmware answers, the group says it has not
  answered yet rather than showing an empty chat, and MeshBench repeats the
  app's opening every second and a half of simulated time, up to six times,
  for firmware that takes a while to start reading its port. **Reconnect**
  does the same by hand. The conversation so far is kept.
- **Contacts and channels are read again** as part of the opening, the way
  the phone app reads them when it connects, so a reconnected node does not
  show an empty contact list until somebody runs `contacts`.

- **A build change made while Play is still starting the bench waits** for
  that start to finish, then brings the node up on its new build. A node
  whose new build will not start is not left switched off: the message
  names the node and the build, and its Firmware group offers **Start**.
- **Giving a node a board keeps what it is.** A repeater moved onto a RAK
  4631 stays a repeater; you only pick a role to change it.

- **Adding, removing or changing a link restarts nothing.** It takes effect
  on the next packet, and settings typed at the nodes stay. Taking a part
  off the bench still restarts it, and the status line says so.

- **Pinning a build is not the same as running it.** Settings › Firmware pins a
  build that each node starts with next time; running nodes carry on with the
  old one, the status line says how many, and each says "still running …"
  with **Restart now**. **Change build** on one node restarts it straight
  away. From a script, `firmware.set` with `apply: true` restarts the running
  nodes it pinned.

- **Settings a restart would lose are shown.** MeshCore keeps region changes
  in memory until `region save`. Typed at a node's Console, they show
  above the console as not saved, with **Save on the node**; after a restart
  as **Lost when … restarted**, with **Type them again and save**. On a
  Breadboard, **Add to its start-up script** puts them, and `region save`,
  into the lines the node is given every time it starts. **Change build**
  says how many would be lost before you pick, with **Save first**.

- **Each node's build is written under its name** on a Breadboard. A node on
  a different build from the rest of the bench is in amber, with a diamond,
  and its tooltip names the build the rest are on, so a bench left half on
  an old build shows it.

![Five repeaters, R3 on a different build from the other four](images/v3-build-labels.png)

From a script, `companion.state` answers `link`: `connected` once the
firmware has answered on it, `waiting` until then. `companion.reconnect`
reopens a link by hand. `companion.raw` puts bytes of a script's own choosing
on the port, and `companion.raw_reply` gives the firmware's answer to them as
`code`, `ok` and, for a refusal, `error` in words. Each row of `nodes.stats`
carries `unsaved` and `lost`, the region lines as the node's panel shows them,
and `running_firmware` while a node runs a build other than the one pinned.

## The board's own screen

![An emulated Heltec V3 on a Breadboard, its display live in its Device controls](images/v3-device.png)

Open an emulated node's **Device** group while it is running. **Its screen** shows
the display as the firmware draws it, read from the board's framebuffer a few
times a second. **Hold this frame** stops following it; **Save a copy** writes
the frame to a PNG. A node built for this computer has no screen, and the group
says so.

The screen is read only while the group is open and the window is showing.
The verb is `board.screenshot`.

![A T-Deck's display, clicked to touch it, with its trackball click and four arrow buttons underneath](images/v3-touch.png)

A board with a touch screen is touched by clicking the picture, and a drag
across it is a finger drawn across the panel. Where the board has a keyboard,
click the picture first and type: Enter and Backspace go too. A T-Deck's
trackball rolls a step for each press of an arrow key, and Shift+Enter clicks it;
the arrow buttons under the picture do the same. The line under
the picture says which of the two the board has. The buttons under it are the
board's own. Each is held for as long as the
mouse holds it, because firmware tells a press from a long press: on many
boards a long press switches the board off. With the keyboard, Space or Enter
holds it. The buttons work once the board is running.

A firmware that puts its screen to sleep often ignores the touch panel until a
button is pressed, as it would in a pocket. The picture still shows what was
last drawn, because the backlight is not modelled. Pressing the board's button
wakes it.

The verbs are `board.touch`, `board.key` and `board.press`. `board.touch` with
`picture` set takes a point on the picture `board.screenshot` draws;
`board.profiles` says which boards have `touch` and a `keyboard`.

## Watching a run

![The Events tab, searched for one node and paused, with the count of events held back](images/v3-events.png)

### The bench clock

![The bench clock open: the time since the start, UTC and London, with the date and time to set](images/v3-clock.png)

A run stands for a date and time, shown beside **Play** in UTC. Click it to read
all three times and to set it:

| Time | What it is |
|---|---|
| Since the start | how long the run has gone on |
| UTC | the date and time the run has reached. MeshCore keeps its own clock in UTC |
| Local time | the same moment at a place, summer time included. **Choose a place** finds one by its city |

1. Put in the **Date** and the **Time**. The time is the chosen place's where
   there is one, and UTC where there is not.
2. Press **Set the clock**. **Use the time now** takes this computer's date and
   time instead.

The nodes' own clocks, their GPS, the stamps on messages and the sun on every
panel follow the bench clock. Before a run it is when the run starts, which is
midnight on 21 December 2026 until it is set: the shortest day, when a solar
node is most likely to fail. During a run the clock moves forward and every
running node is told. A companion takes the time from the app connected to it,
and one with no app takes it when one connects.

An earlier time than the bench has reached is refused: "the nodes' clocks are
already past that, and MeshCore does not put a clock back: start the run again
to use an earlier time". **Start again** does both at once. MeshCore's own clock
starts on 15 May 2024, so nothing before that is taken.

The date, time and place are saved with a network and with a Breadboard. The
verb is `sim.clock`.

### The timeline

The panel under the map is a timeline from the start, before anything has been
sent. The large clock at its top left is the run's own time; click it to run to
a time. Each node has a numbered row:

- **The dot** is green while the node's firmware runs. Click it to stop or
  start the node.
- **▸** folds the row out into what the node sent, heard and missed, each on a
  line of its own.
- **The bars** are transmissions and the ticks are receptions, amber where one
  failed. Click either to open its packet.

Drag the playhead ahead to run to that time (`sim.run`), or back to open the
last packet sent by then. The list beside the clock sets how much time the
ruler covers, and the magnifier keeps only the rows whose name has what is
typed.

### Under the Breadboard

![A chain of five repeaters on the Breadboard, with the timeline of one advert passing along it](images/v3-bench-timeline.png)

The same tabs are under the Breadboard, for the run on the bench, and picking a
row there selects the part. **Record** keeps the bench's packets the same way.

### The other tabs

**Events** lists what happened, newest first. The search box keeps only events
that mention what is typed: a node, a packet type, a reason. **Hold** keeps the
list still while the run goes on, and counts the events held back; **Follow**
catches up. Clicking an event opens it in **Packet**: who sent it, who heard
it, who missed it and why. The verbs are `events.recent` and `packet.open`.

**Scoreboard** ranks the nodes by the share of time each spends sending, over
the whole run or its last stretch, and marks one that is over the duty limit or
close to it (`nodes.scores`, with `last_s` for the stretch). Clicking a column's
heading sorts by it, and clicking it again turns the order round.

![Who relayed it: the advert R3 sent, and the nodes that passed it on, in order](images/v3-who-relayed.png)

**Last send**, in a node's Node group, and **Who relayed it** beside an open
packet, follow
the last packet the node sent: which nodes passed it on, in the order they
did, which heard it and stayed quiet, and which never heard it. Pressing it
again follows it further as the run goes on. The verb is `packet.journey`, given a
`node` or a packet `id`.

Beside each node that heard it and stayed quiet is what kept it from relaying:

| It says | What it means |
|---|---|
| *a companion, and companions leave relaying to repeaters* | the same is said of a room server |
| *it only listens* | an observer or an emitter runs no firmware that relays |
| *it was sent along a set route, and only the nodes named in it relay* | the message was not flooded |
| *sent to region #north, and it is in no region* | give the repeater the region, or clear the sender's **Scope** |
| *it heard it only just now, and may still* | repeaters wait their turn; press it again |
| *its firmware does not say why* | nothing known about the node or the message rules a relay out |

The firmware reports no reason itself, so these are worked out from the node and
the message. `packet.journey` answers them as `not_relayed_why`.

A companion's **Scope**, under **Messages**, is the region its messages are sent
to. It offers the regions nodes on this network are in, and takes any other.
Empty is no region.

### Checks a script recorded

![Checks recorded: one passed and one failed, with what was wanted and what came back](images/v3-checks.png)

A script that tests something records its own verdicts with `test.record`:
what was checked, whether it passed, and what was wanted and what came back.
They are kept with the session and shown under **Checks recorded** in the
Breadboard's panel, and in the **Checks** tab under a
Field's map. **Clear the results** starts a new set (`test.clear`). While a
capture file is being written, every check so far is written beside it under
the capture's name with `.results.json`, so the verdicts travel with the
frames they are about. `test.results` lists them.

### Traffic, and when a run passes

![Run, Schedule and checks: two companions sending on a timer, and a pass condition](images/v3-schedule.png)

**Run**, **Schedule and checks** has a node send at a stated time, once or
repeating, and lists what must be true for the run to pass. Traffic starts from
the nodes' own firmware: **Advert** in a node's Firmware group asks its
firmware for one. A message carries the run's own time, shown in
UTC, so the same run has the same messages. **×** on a line takes that message
or that condition off the list (`schedule.remove`, `assert.remove`).

**Run**, **Events and jobs** lists long work, such as measuring links or a
download, with a button that stops it.

## Coverage

![Coverage of a whole network: the picture on the map, and the key to its colours in the panel](images/v3-coverage.png)

**Build**, **Coverage** draws on the map where the network is heard. Choose what
to ask, then press **Draw**:

- **What one node reaches** draws one node's reach over its own 60 km square
  (`coverage.compute`).
- **Where anything is heard** draws the best answer from any repeater or room
  server, over the whole network and 60 km round every station, or over **What
  is on screen** (`coverage.map`).
- **A planning question** draws where a new repeater would help and where one
  failure would hurt (`coverage.start`).

The key under the buttons says what each colour means. For reach, the brighter
the colour, the more there is to spare. Teal is one way: somebody there hears
the network and cannot answer it. Ground with no colour is out of reach.

![A planning question: how many repeaters each place hears, with the totals under the key](images/v3-coverage-plan.png)

The planning questions count repeaters and room servers only, because a
companion relays nothing:

| Question | What it draws |
|---|---|
| Where nobody is reached | the gaps |
| Repeaters heard | one, two, or three or more. Where there is one, a single failure cuts the place off |
| Strongest repeater | one colour for each repeater, over the ground it serves best |

**Add up** gives the picture as three numbers: how much of the ground nobody
reaches, how many repeaters a place hears on average, and how much of the
ground one failure would cut off
(`coverage.totals`).

A large network takes a while. The panel counts the rows as they are done, and
**Stop** ends it, leaving the map as it was.

**Detail** is how many squares the picture has along its long side, from 240 to
3840 (`coverage.resolution`). Twice as many take about four times as long. Once
drawn, the panel says how wide one square is on the ground. For the smallest
squares, zoom in and set **Area** to **What is on screen**: the same number of
squares then covers less ground. One node's own coverage is never drawn with
fewer than 800, and 3840 needs about 3 GB of free memory.

**Hide** takes the picture off the map and keeps it, and **Show** puts it back.
The **Coverage** button in the strip under the map does the same (`map.layer`).
**Clear** removes it (`coverage.clear`).

**Count the buildings** fetches the houses around the nodes, once, and draws the
same question again with what the walls cost (`environ.fetch`). **Leave
buildings out** takes them away (`rf.environment`). The same button is beside
the answer in Guided, **Will a repeater here work?** Either way the links are
measured again. A node placed afterwards has no buildings around it until **Get
the new buildings** is pressed.

Coverage is an estimate: no multipath, and bare earth wherever the terrain is
not downloaded. Where some of it is missing, the line under the map says how
much, and **Get the hills** beside it gives the size of the download, fetches
the ground and draws the same coverage again (`coverage.fetch_ground`).

## Routes

![Explain, Routes: the paths between two nodes, best first, and the same routes drawn on the map](images/v3-routes.png)

Explain, Routes lists the paths a message could take between two nodes, picked
from two lists, best first, with the hops each passes through and its longest
hop. **Draw** shows them on the map without changing what is
selected, so the panel stays open; hovering a route on the map draws it alone.
With nodes selected on the map, **Routes** in the panel lists the same from the
first to the last. A pair with no path says
where the way between them breaks: the nearest two nodes either side of the
gap, and how far apart they are. It then looks for places new masts would join
them, and says if there are none.

Nodes already on the map are joined only where the map draws a link that closes,
and only repeaters carry a route on: a companion or a room server can end one.
The first route says why it is best: it needs the fewest new masts, or of those
that need the same, has the fewest hops, or then the shortest longest hop.

![A route that needs one new mast: where it would stand, and the button that puts a repeater there](images/v3-route-new-mast.png)

A route that needs a new mast says where it would stand, how high the ground is
there and which node is nearest. **Put a repeater there** adds it to the map on
a 15 m mast, sending at 22 dBm. Once its links are measured, **Find**
again shows the route over it. The verb is `nodes.place`.

The verb behind the search is
`plan.routes`, given `from` and `to`, or without them, the first and last
selected nodes.

![Explain, Routes: no links join the two, with the nearest pair and the distance between](images/v3-route-gap.png)

## Weak points

![Explain, Weak points: a repeater and the nodes that depend on it, with the rest of the map dimmed](images/tut-weak-row.png)

Explain, Weak points lists the repeaters whose loss would cut other nodes off
from the largest part of the network, worst first. Pressing one names those
nodes and dims the rest of the map. It counts links that close in both
directions, follows the links as they change, and needs no firmware running. The
verb is `plan.weak_points`, and
[the tutorial](tutorial-weak-points.html) goes through it.

## Setting up an experiment

![Compare, Experiment, Set up: two builds compared, the senders, seeds and run length](images/v3-experiment.png)

Compare, Experiment opens on **Set up** until an experiment has run. Tick the
repeater builds to compare and press **Compare these**: each build is one arm.
**Try a setting at several values** adds a setting, such as how long repeaters
wait before repeating, crossed with the arms already there. **Another
setting…** takes any the repeater's console has, by the name it has there. Choose the companions that send, the
seeds, and how long each run lasts; **The message itself** sets when it is
sent, how far apart, how big and in which region. **Run** runs every arm under
every seed, each in its own engine, and the results open beside it with the
delivered share of each run as a grid of arms against seeds. A run that stops
before its message is sent is refused, since it would measure nothing. The
verbs are `experiment.define`, `experiment.vary`, `experiment.start` and
`experiment.export`.

## What the real network heard

**Against the real network**, in Compare and in Run, fetches what a CoreScope deployment's
observers heard and compares it with what the model predicts for the same
links. Under the verdict, **What the real network heard** lists the
receptions: when, which observer heard it, the last hop, the hops and the SNR,
sortable by any column. Hovering a row gives the full time, the node it came
from and the packet. The verb is `validate.fetch`.

**Correct to** adds the difference to every link as extra loss
(`validate.calibrate`). The links are measured again and the comparison follows
them without fetching. **Default** takes it off (`validate.uncalibrate`).

### Links that work

Fitting to what was heard says nothing about the links that were never heard.
**Links that work** counts both. For each repeater, it takes the packets that some
other observer proves were sent, and counts how many of them each observer heard:

- Half or more is a link that works. One in twenty or fewer is one that does not.
  Anything between is left out.
- It then says how many of the working links the model has right, and how many it
  says work that were never heard.
- The extra loss it offers is the one that gets as many wrong each way, so the
  number of links comes out about right.

It needs a CoreScope that lists every copy each observer heard. Only links into an
observer can be checked, and only from repeaters whose path hash is two bytes or
more. A link never heard is not always a weak one: the observer may be somewhere
noisy.

## Opening a file by dropping it

Drop a file anywhere on the window and it goes where that kind of file is used:

| file | what happens |
|---|---|
| `.json` | the network opens, beside any already open |
| `.uf2` `.bin` `.hex` `.elf` `.zip` | the build is read and listed in Firmware, ready to import |
| `.csv` `.tsv` `.kml` `.kmz` `.gpx` | the places are read, ready to import as nodes |
| `.geojson` | the area is added to the study area |

Anything else is refused by name, with the list of what is taken.

## Panels and windows

The edges of the side panel and of the panel under the map can be dragged. An
edge also takes the keyboard: Tab to it and use the arrow keys. Double-click
puts one back to where it starts. No part goes below the size it can be used
at, and none takes the last of the map. The sizes are kept between sessions.

**Open in its own window** puts a thing on a second screen:

| what | where it is |
|---|---|
| a panel, a node, or a tab under the map or the bench | its **≡** menu |
| a node | also its right-click menu on the map |
| the map | the right end of the strip under it, or the Window menu |

A window beside the main one is live. A node's or a panel's keeps what it was
opened for, whatever is selected in the main window afterwards. The map's
follows: a node picked in either window is picked in both, and a step-by-step
started from its right-click menu runs in the main window, where the steps are.
A Breadboard node's window leaves out its wires, battery and panel, which belong
to the drawing in the main window.

`panel.pop_out` opens one by name (`Events`, `Map`), `node.window` opens a
node's, and `window.close` closes either.

Settings, Interface has **Gather windows** and **Close the extra windows**, and
**Windows beside the main one: Stay above / Stack as usual**, kept between
sessions (`ui.keep_above`). Whether a window can stay above is the desktop's
decision: some window managers ignore the request.

### Docking

![Import dragged by its tab to the left edge of the window, where a panel would go shown in blue](images/v3-docking.png)

Panels stay where they are until docking is turned on:

1. Turn on **Dock panels anywhere** in Settings, Interface, or in the Window
   menu.
2. Drag a panel by its tab. The places it can go light up.
3. Drop it on an edge of the window for a group of its own, or on another
   panel's tabs to join them.

Each mode remembers its own arrangement. **Window › Reset this workspace** puts
the mode in use back, and turning docking off returns the window's own layout.

### Arrangements

**Window**, **Arrangements**, **Keep this one…** keeps what is on screen under a
name (`view.save`), and choosing the name puts it back (`view.load`): the mode,
what is open and where it is docked, the size of each part, the text size, and the windows beside the main one with their size
and place. System, **Windows and
layout** lists them too, and forgets one. Windows the arrangement does not have
are closed. One kept on a
screen that is no longer connected opens where the desktop puts it, since its
old place cannot be reached.

A Wayland desktop does not tell an application where its windows are, so there a
window comes back at its size and the desktop chooses the place. On X11 and
macOS it comes back where it stood. An arrangement kept by an earlier version
has no windows in it and leaves the open ones alone.

Escape closes the topmost thing that is open: a menu, a dialog, or an action's
form. Pressed while something is being dragged, it puts it back where it was.

## Help and the manual

![Settings, Help: the keys, what a run assumes, and the manual kept on this computer](images/v3-help.png)

Settings, Help lists the keys and what every run assumes. **Keep a copy on this
computer** fetches this manual, about 11 MB, so Help opens it with no network.
**Update the copy** fetches it again; the old copy stays readable until the new
one is whole.

## Licences

![Settings, Licences: what MeshBench carries and downloads, and the terms of each](images/v3-licences.png)

Settings, Licences lists what MeshBench carries and what it downloads at run
time, grouped, with each licence's text behind a click. The search box filters
by project or licence. The list is built into the application, so it needs no
network.

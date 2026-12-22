# The board view

One board, and whether it is behaving like the board its profile says it is.

![The board view: the panel and its parts on the left, the radio table in the middle, the console along the bottom](images/board-view.png)

This page describes the board view of the older window, opened by
`meshbench workbench`. In MeshBench 3 the same board is on the node's
[Device tab](meshbench-3.html): its screen, its buttons and how it is wired. The
tables that compare the profile with the chip are in the older window only, and
`node.boardview` opens the Device tab in a window of its own.

The Hardware tab in a node's own window draws a board so somebody can recognise
it and press its buttons. That is what an operator and an application developer
need. The board view asks a different question, for the person who already knows
what the board is and cannot change it: does the thing in front of them match
its own declared wiring, and if not, which line is lying.

It is a window rather than a tab because the move it exists for is "the log said
this, so what did the pin do", and that needs the log and the table on screen at
once.

## Opening it

A node must be running an emulated board image. Native builds are the host's own
binary and have no board behind them, so there is nothing for the window to
compare.

- **From the interface.** Open the node's window, go to the Hardware tab, and
  press the button for the board view.
- **From a script.** `node.boardview`, or `wb.board_view(node)` in the Python
  and Go clients. `tab` picks which table it opens on, and a name that is
  neither is refused rather than quietly opening the default.

```python
wb.board_view("Abernethy Repeater")
wb.board_view("Abernethy Repeater", tab="Wiring")
```

One window per node. Asking again for a node that already has one brings the
existing window back rather than opening a second copy, which is also how a
window dragged off the edge of a screen is recovered.

## The four regions

**The panel and the parts index, on the left.** The board's own display at a
whole-number scale, with every part the profile declares listed underneath as an
index. Picking a part in the index selects its row in the table.

**The controls, beside the panel.** Everything on this board that can be driven:
its buttons, its trackball, its keyboard, the card in its slot, its touch layer.

**The tables, in the middle.** Two of them, `Radio` and `Wiring`.

**The inspector, down the right.** What the selected row means: its declared and
observed halves again, and the board profile's own account of why the row is
worth having.

**The console, along the bottom.** What the board printed and what its emulator
said, with a box to type at it.

Along the top, the board is named with what it is: its microcontroller, its
vendor, its radio, and whether it is emulated. `save a picture...` writes the
panel out as an image, `reset` restarts the board, and the pill says whether it
is running.

Along the bottom, a count of what the open table concluded: `8 checked, 1 not
modelled`. That line is the window's summary, and a table with nothing but
`agrees` on it says so there.

## The panel

The display is drawn at whole multiples of its own resolution: 1:1, 2:1, 3:1.
Steps rather than a zoom, because those are the only honest sizes. A continuous
control would offer a hundred positions of which three show the firmware's
pixels and the rest show an interpolation of them.

The line under the panel says what it is and how it is being drawn:

    128 × 64 · SSD1306 · 2:1

The scale is part of that line because a panel at 1:1 and the same panel at 2:1
are different evidence, and nothing else on the screen would say which is on
show.

What is drawn is what the firmware drew, and nothing else. There is no backlight,
no viewing angle and no refresh artefact, so a panel here is cleaner than the one
on the desk.

A panel that is off after an idle is not a fault: the firmware switches it off
and the board's own button brings it back. The Display row says `asleep` rather
than reporting nothing.

The panel can be given a window of its own, which is what to do when the board
is being watched rather than driven.

### Driving the board

**Buttons and the trackball** are pressed from the controls beside the panel. A
press moves the real pin, under either emulator.

**The keyboard goes to whatever has focus.** Click the panel first, then type,
and the keys reach the board's own keyboard. The caption beside the control says
so rather than leaving it to be discovered, because a keyboard that silently
needs a click first is one somebody concludes is broken.

**A tap is turned before it is sent.** Where a panel is mounted rotated, a touch
is rotated back to the coordinates the firmware expects, or every tap lands
somewhere else.

**No control is offered for a part nothing models.** A board's battery meter has
no slider, because nothing models the converter behind it and a slider setting a
voltage the firmware cannot read would be a control that lies. The Wiring table
says so on that row instead.

## The tables

### Radio

The comparison that answers today. Every row is something the firmware really
left in the chip's registers, beside what the board's profile claims it should
be.

| row | what it compares |
|---|---|
| transmit power | what `SetTxParams` asked the PA for, against what the board's chip can do |
| frequency | the chip's tuned frequency against the board's declared band |
| modulation | spreading factor, bandwidth and coding rate as the firmware set them |
| receive gain | register `0x08AC`: `0x96` boosted, `0x94` power saving |
| interrupts | the mask the firmware enabled, and how many fired |
| spurious interrupts | deliberately injected false detections, on the faulty-radio preset |

The transmit power row is worth reading closely. The board's figure is the power
at the chip. What leaves the antenna is that less the feedline, plus the
front-end module where one is switched in.

A build compiled for another region asks for less power without saying so, and
this row is where that shows.

### Wiring

![The Wiring table: what the board declares, what came back, and a verdict on each row](images/board-view-wiring.png)

What the board declares it is wired as. Most rows read `not instrumented`,
because nothing watches most GPIOs, and that is stated rather than printed as a
dash somebody would read as "low".

The rows that do come back are the ones something reads: the front-end module's
enable line, the display, the parts that are driven, the lamps on a board
running under Renode, and the console.

### The console rate

Under `Console` on the Wiring table, the rate the board's console is running
at.

The rate is not a setting. It is the divider the firmware wrote into the chip's
own UART, handed back with the radio's other registers, so the row is a reading
rather than a preference. A firmware that changes its mind mid-run changes what
is printed here.

| what it says | what it means |
|---|---|
| `115201 baud` | the firmware asked for this. The figure comes through an integer division, so it lands beside a round number rather than on it |
| `no line rate` | this board's console is the USB device, which carries packets rather than a bit stream |
| `nothing reported` | the board is running and the emulator is older than the field |
| `not running` | the board has not been started |

**Take the reading after the board has settled.** The ROM bootloader and the
application need not agree about the rate, so a figure read during boot may be
one nothing is using by the time anybody looks.

**The rate assumes the UART is clocked from the APB.** An ESP32's UART can be
driven from the crystal instead, and which one it is lives in a register the
emulator does not read, so a firmware that chooses the crystal is reported at
twice the rate it set. Nothing in the row says so, which is the honest reason
to treat a figure that is exactly double a rate you recognise as this rather
than as the firmware doing something strange.

A board whose console is on USB reports no rate, and that is not a gap. USB
carries framed packets and the rate a host asks for is discarded at both ends,
so a number here would be an invention. Such a board's UART0 is still running,
because the ROM bootloader prints there, but what it is doing is not the console
and the row does not quote it as though it were.

### Verdicts

Every row carries one. The two interesting answers are both about an absence,
and keeping them apart is what the window is for.

| verdict | meaning |
|---|---|
| `agrees` | declared, and the firmware is using it as declared |
| `diverged` | the firmware left it as something the board did not declare. The only one that is a fault on sight |
| `silent` | declared, and nothing has come back. A button nobody pressed is silent and correct |
| `not modelled` | there is no model for this part, so there is nothing to observe. About MeshBench, not about the board |
| blank | nothing observable is claimed for it yet |

### External flash

A board that carries QSPI flash has a row for it under `Storage`. The row shows
the part and its size, says whether the chip is modelled, and names the pins in
its explanation. This is where an OTA build stages an update, so a board whose
flash is not modelled cannot take one: the update waits for a chip that never
answers.

![The Storage row on a SenseCAP Solar P1](images/board-view-external-flash.png)

### Lamps

How a lamp is drawn depends on whether anything watches its pin.

**Under Renode, a lamp is watched.** Each declared lamp pin's output is
followed from inside the machine, so the lamp is drawn lit or unlit as the
firmware last drove it, and its row on the Wiring table says what it saw:

| observed | verdict | meaning |
|---|---|---|
| `lit, changed 3 times` | `agrees` | the firmware last drove it on |
| `off, changed 3 times` | `agrees` | the firmware last drove it off |
| `never driven` | `silent` | the board is running and the firmware has not touched the pin |
| `not powered` | blank | the board is not running |

The count is there because a flash can begin and end between two frames of
the window, and an unlit lamp says nothing about whether it lit a moment ago.

**Under QEMU, nothing watches a lamp's pin**, so an ESP32 board's lamp is drawn
as an outline rather than as an unlit lamp, and its row says
`no watcher on this pin` and `not modelled`. "Off" and "not modelled" are
different facts, and the second is a statement about the simulator.

From a script, `nodes.stats` carries the same reading under `lamps`, keyed by
pin:

```json
"lamps": {"35": {"changes": 3, "lit": false}, "36": {"changes": 3, "lit": false}}
```

The field is absent, rather than empty, on a board whose lamps nothing watches,
because "every lamp off" and "not watched" are different answers.

The inspector under the selection gives the board profile's own account of what
the row does, including what it would take to tell a silent row from a broken
one.

## The console

Two voices, a tab apart, because they answer different questions.

**Console** is what the firmware chose to print. **Emulator** is what QEMU or
Renode said about running it. A board that says nothing on one and a great deal
on the other has already told you which half of the problem you have, and the
emulator's half is invisible from inside the guest, which is exactly when it is
needed.

The tab is labelled `Emulator` rather than `QEMU` or `Renode` because which one
is running follows from the board's microcontroller rather than from any choice,
and the window reads the same either way.

**The strip follows the newest line** until you scroll up, and follows again the
moment you scroll back to the bottom. A board that is talking produces a line
every few hundred milliseconds, and a strip that had to be dragged after each
one would be unreadable.

**The strip is resized by dragging the rule above it.** It grows and the table
gives way, between 56 and 460 dp. The floor holds the two tabs and a line: a
strip shrunk past that could not be read or grabbed again.

**`last 40 of 3812`** in the corner says what is on screen against what the file
holds, so a tail does not read as the whole of it. The node window's Output tab
is where the whole of it lives.

### Sending a command

The box along the bottom takes a line and sends it on Enter, or on `send`. The
box clears, and the line appears in the console.

It is there on both tabs. The tabs choose what is being read and the box chooses
what is sent, which are different questions.

**What is accepted depends on what the node is**, and the box routes for you.

- A **repeater** reads typed text. Its vocabulary is the firmware's own console.
- A **companion** speaks a framed protocol whose command line is meshcore-cli's
  vocabulary: `advert`, `floodadv`, `public <msg>`, `chan <n> <msg>`,
  `msg <contact> <msg>`, `login <contact> <password>`, `req_status <contact>`,
  `cmd <contact> <command>`, `scope <name>`, `infos`, `ver`, `contacts`,
  `sync_msgs`, `set`, `time`.
  There is no `send`.

### A console of binary records

Most firmware prints text and reads text. A firmware that logs with defmt
sends binary records instead, each opened by the bytes `0xFF 0x00`, and on
such a port the command line takes only companion frames: a line is a
`CMD_RUN_CLI_COMMAND` frame, and its answer comes back as
`RESP_CODE_CLI_REPLY` frames. Text typed at it is not a frame and is dropped.

MeshBench recognises the port from what the node says. Once a record has gone
past, the console says so in a line of its own:

    (this firmware logs binary records and takes commands as frames: its log is shown as text and what is typed here is sent framed)

From then on the log is shown as text and each line typed in the box is sent
as a frame. Provisioning, the fleet commands, experiment arms and the board
probes send their lines the same way, so they reach the node too.

![A console of binary records: the log as text, and ver, get name and advert answered](images/console-framed.png)

A defmt record sends the index of its format string and the value of each
argument. The format strings are not on the board at all: they are kept in
the ELF the image was built from, as symbols. Given that ELF, the console
shows every record as it was written - its timestamp, its level and the line
with each value in place, numbers, byte arrays and enums included.

![A defmt log read whole: timestamp, level and line](images/console-defmt.png)

1. Open **Settings > Firmware > Builds** and click the build the node runs.
2. Under **Symbols**, press **Choose ELF…** and choose the ELF the image was
   built from: for a Rust firmware, the file under
   `target/thumbv7em-none-eabihf/release/` that the image was made from.
3. Start the node, or restart it if it was running.

![A build's details: Symbols names the ELF](images/firmware-build-symbols.png)

The ELF must be the one the image was made from: another build's symbols name
other strings at the same indexes. **Clear** removes it. Without it the log is
shown as far as the wire carries it: a string argument is shown whole, and a
line made of numbers alone has no text on the wire and is not shown.

:::ways
::gui
The build's details in **Settings > Firmware > Builds**: **Symbols**, **Choose
ELF…**.
::socket
```json
{"id":1,"method":"firmware.update","params":{"version":"my-build","board":"Xiao_nrf52","symbols":"/home/me/fw/target/thumbv7em-none-eabihf/release/repeater"}}
```
:::

**What it refuses, and why:** `is not an ELF file, so it carries no symbols`
for anything else, and the change is refused while a node is running the
build, as every change to a build is: stop it first.

### Talking to one node

`msg`, `login`, `req_status` and `cmd` address one contact, by the name the
node holds it under or by its public key in hex. Run `contacts` first: a name is
looked up among the contacts the node has listed, and one it has not listed is
refused with `holds no contact`. A key is sent as given, and the firmware itself
answers `not found` if it does not hold it.

`msg`, `login` and `req_status` are each answered twice in the console, each
line stamped with the simulated time it arrived:

1. when the firmware takes it - `sent msg to West Lomond by flood, waiting up to
   7060 ms`. By flood means the node knew no path and the message goes
   everywhere; by direct means it follows the path it learned last time.
2. when the other end answers - `delivered to West Lomond after 1240 ms`,
   `login ok from 49d7bdbd0a3e`, `status from 49d7bdbd0a3e, 60 bytes`, or
   `refused` with the reason.

A message whose ack never comes back gets `no ack from West Lomond within
7060 ms` once the firmware's wait is over. A
repeater answers a status request only from a client that has logged in to it,
so `login` comes before `req_status`, as it does on a phone.

`cmd <contact> <command>` runs a command on that node over the air, as an
operator's phone administers a repeater it cannot plug into: the command is the
same line the node's own serial console takes, such as `get name` or
`set af 7`. The node runs it only for a sender logged in to it as admin, so
`login` comes first. A command from a sender that is not logged in gets no
answer at all. Nothing is acked: the answer is the node's own reply, printed as
`reply from <key>: <text>` with the simulated time it arrived.

`scope <name>` sets the region the node's floods go out under, and `scope *`
sends unscoped. The same commands work in a fixture's schedule.

![A companion's CLI tab: a login, a status request and a direct message, each answered](images/companion-cli-direct.png)

Text typed at a companion through a repeater's console is echoed locally and
goes nowhere, which looks exactly like a command that ran and did nothing. The
box will not do that to you.

Nothing is echoed twice: the line is written into the console buffer before the
bytes reach the board, so what appears is the board's own record rather than a
copy from the interface.

**On a paused run, a command waits for play.** The firmware answers as soon as
it reads the line, so `advert` is answered `OK - Advert sent` whether or not the
clock is running, but nothing reaches the air until the engine steps. While the
clock is stopped, the console adds a line of its own under the reply:

    > advert
      -> OK - Advert sent
    (the run is paused: anything this sends is queued and goes on the air when it plays)

The line is bracketed so it cannot be read as something the node said. It is
not added while the run is playing, or for a command held with `at_ms`, which
runs inside a step rather than waiting for one.

### Decoding a companion

A companion's serial carries the framed protocol, so read a byte at a time it is
a wall of escapes with the answer buried in it. Typing `ver` at one shows the
board name and the firmware version legible inside them.

The `decode` tick reads those frames out. MeshCore's framing is `>` from the
node or `<` towards it, a little-endian length, then a payload, and each payload
is decoded and printed as a line:

    <- self: "C4894FDF" at 0.00000,0.00000, 869.618 MHz SF8 CR5, 22 dBm

That single line carries the board's name, position, frequency, spreading
factor, coding rate and transmit power, none of which is readable in the escaped
form.

**What is not a frame stays as it was.** A board prints plain text on the same
port it frames on, so the bootloader and any error it logged sit beside the
decoded frames rather than being replaced by them. The bootloader is what says
whether the board started at all, and a decode that hid it would cost more than
it gave.

A response this build does not recognise is still printed, by number rather than
by name. The firmware gains responses faster than anything tracks them, and a
decoder that drew nothing for an unfamiliar frame would be least useful exactly
when something new is happening.

It is off by default, and the wire is what shows. That is still what the board
actually sent, and this window is about what the board actually did. The tick
appears only where there is something framed to decode, since a tick offering to
make plain text readable could only puzzle whoever found it.

## The window itself

The board view is one of the workbench's pop-out windows, and behaves as the
node, firmware and output windows do.

- **Drag it by its title bar.**
- **Maximise** from the title bar, and again to come back to the size it was.
  It fills the screen it is on.
- **Resize** by the grip in the bottom-right corner.
- **A window that opens taller than the screen is fitted to it** as soon as the
  screen is known, leaving room at the edges so the title bar stays reachable.

Under a Wayland compositor these windows are layer surfaces, which the
compositor neither decorates nor resizes. The title bar and the grip are the
window's own, which is why they are there rather than the desktop's.

Whether a pop-out window stays above the main one is a setting, read when the
window opens.

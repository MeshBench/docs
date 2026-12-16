# MeshBench 3

MeshBench 3 is the workbench in a single window. It starts from a goal rather
than from a panel, keeps every control beside the map, and asks before it
downloads anything a run needs.

![The start screen: six goals, the shipped networks, and the bench behind them](images/v3-start.png)

## Guided and Full

**Guided** opens on the start screen: pick a goal and it walks you through it,
or type what you want into the search box. **Full** shows every control,
grouped by mode: Build, Run, Explain, Compare and Connect. The switch is at the
top left, and System, Interface chooses which one the window opens in.

Every control runs a verb, and the verb is named beside it. A script reaches
the same thing over the control socket.

## Field and Breadboard

A **Field** is a network on a map: real places, terrain, and links worked out
from both. A **Breadboard** is a few nodes on a bench with no map, each pair
of nodes joined by a link whose loss you set. New bench offers both, and up to
four Fields can be open at once, each in its own tab.

## Running a node on a real board

On a Breadboard, a node runs either on this computer, as MeshCore built for
it, or on a real board, emulated: the published image for that board, with its
own screen, buttons and LEDs. Choose the board in the node's Overview tab,
under Runs on, or drag a device from Devices onto the bench.

Two emulated boards run at a time. A third moves the earliest of the others
back to this computer and says so, because each board is a whole emulator
running at about real time.

## When something has not been downloaded

A run can need things that are fetched once and kept: a build for this
computer, a board's published image, the emulator a board runs in, and for an
nRF52 board, the Nordic SoftDevice its image is built on top of.

![The notice when a board's image is not on this computer yet](images/v3-needs.png)

Before anything is fetched, a notice names what is missing, its size where
that is known, and which nodes wait on it:

1. Press Play, or choose a board for a node.
2. If something is missing, the notice lists it. **Download** (or **Download
   and play**) fetches it, then carries on. **Not now** changes nothing: a node
   whose board image was declined stays on this computer.
3. A piece that is only known once another lands, such as the SoftDevice under
   a fresh nRF52 image, joins the list and is fetched too.

**Stop waiting** closes the notice and leaves the downloads running; they are
listed in Events and jobs. The verb behind the notice is `run.needs`, which
answers each missing piece with the verb that fetches it.

## The board's own screen

![An emulated Heltec V3 on a Breadboard, its display live in the Device tab](images/v3-device.png)

Open an emulated node's Device tab while it is running. **Its screen** shows
the display as the firmware draws it, read from the board's framebuffer a few
times a second. **Hold this frame** stops following it; **Save a copy** writes
the frame to a PNG. A node built for this computer has no screen, and the tab
says so.

The screen is read only while the tab is open and the window is showing.
The verb is `board.screenshot`.

## Help and the manual

![System, Help: the keys, what a run assumes, and the manual kept on this computer](images/v3-help.png)

System, Help lists the keys and what every run assumes. **Keep a copy on this
computer** fetches this manual, about 11 MB, so Help opens it with no network.
**Update the copy** fetches it again; the old copy stays readable until the new
one is whole.

## Licences

![System, Licences: what MeshBench carries and downloads, and the terms of each](images/v3-licences.png)

System, Licences lists what MeshBench carries and what it downloads at run
time, grouped, with each licence's text behind a click. The search box filters
by project or licence. The list is built into the application, so it needs no
network.

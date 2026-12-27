# Auto-reload when you build

Changing firmware on a real board means a build, a cable, an upload and a wait.
On an emulated board it is the build and nothing else: MeshBench follows the
file your build makes, and restarts the board on it.

**You need** a MeshCore checkout that builds with PlatformIO, built once, so
there is a file to follow. This takes about five minutes.

## 1. Load the build, and follow it

Open **Network > Firmware library** and press **Add your own > Browse…**. Choose
`firmware.bin`, which PlatformIO leaves in `.pio/build/` under the name of what
you built: here, `.pio/build/Heltec_v3_repeater/firmware.bin`.

Tick **Auto-reload on change**, then press **Import**.

![Auto-reload on change, ticked before importing](images/tut-reload-tick.png)

## 2. Put it on a node

On a Breadboard, click the node. Under **Firmware**, set **Runs on** to the
board the build is for and **Build** to the build's label. Here that is **Heltec
V3** and **local**, on the relay of the **Hidden terminal** bench.

On the map, **Pin to matching nodes** does this at import for every node on that
board running that application.

Press **Play** and wait for the board to start.

## 3. Change something, and build

Edit the firmware as you always do. This adds a third line to the repeater's
screen, in `src/helpers/ui/server/UITask.cpp`:

```cpp
// transmit power
_display->setCursor(0, 40);
sprintf(tmp, "TX: %d dBm", _node_prefs->tx_power_dbm);
_display->print(tmp);
```

Build it with the usual command:

```bash
pio run -e Heltec_v3_repeater
```

![The change, and the build that finished](images/tut-reload-build.png)

## 4. Look at the board

It restarts within a few seconds of the build finishing, and comes up on the new
one. The rest of the mesh carries on around it.

![The same board, now with a third line on its screen](images/tut-reload-after.png)

The board keeps what its firmware stored, as a real one does when it is
reflashed: its name, its keys, its contacts and its settings. To start from
nothing instead, press **Wipe…** under **Firmware**.

## 5. Stop following it

In the firmware library, choose the board, find the build under **Your own
builds** and press **Details**. Untick **Auto-reload on change**. **Reload now**
takes the file once, whenever you press it.

![The build's details](images/tut-reload-details.png)

From a script, `firmware.watch` follows a build and `firmware.reload` takes it
once.

## When it does not work

| what you see | what to do |
|---|---|
| nothing restarts | the new file is the same as the old one. MeshBench compares what is in it, so a build that changed nothing restarts nothing |
| a warning that the build `changed on disk and was not taken again` | the new file does not run on that board. The nodes stay on the old build, and the warning says what is wrong with the new one |
| the screen is blank | the firmware turns its screen off after a while. Use **Press PRG** under **Firmware** to wake it |

[Auto-reload on change](firmware-library.html#auto-reload-on-change) has the
rest: how often the file is looked at, and what happens to a change made while
MeshBench is closed.

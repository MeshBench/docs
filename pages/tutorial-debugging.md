# Stop firmware on a breakpoint

A repeater that will not pass a packet on has a reason, and the reason is a line
of code. This runs your own build of MeshCore on an emulated board, attaches
your editor to it, and stops on the line that decides. No board, no probe and no
wires.

**You need** a MeshCore checkout that builds with PlatformIO, and VS Code or
VSCodium. It takes about ten minutes once the build is done.

## 1. Build the firmware

```bash
git clone https://github.com/meshcore-dev/MeshCore
cd MeshCore
pio run -e Heltec_v3_repeater
```

Two of the files PlatformIO leaves in `.pio/build/Heltec_v3_repeater` matter
here. `firmware.bin` is what a board runs. `firmware.elf` is the same build with its line numbers,
which is what the debugger reads. Keep the pair together: a breakpoint set from
one build lands in the wrong place in another.

## 2. Put it on a board

In MeshBench, press **New bench** and choose **Hidden terminal**: two companions
that cannot hear each other, and a relay between them.

Load the build. Open **Network > Firmware library**, press **Add your own >
Browse…**, choose `firmware.bin`, and press **Import**.

![Your build, ready to import](images/tut-dbg-import.png)

The board and the application are read from the folder the build was made in. The
bootloader and partition table beside it are joined on, so there is no merge
step. The label is what the build is called from here on.

Press **Done** and click **Relay**. Under **Firmware**, set **Runs on** to
**Heltec V3** and **Build** to **local**.

![The relay, on an emulated Heltec V3 with your build](images/tut-dbg-board.png)

Press **Play** and wait for the board's screen to show its settings.

## 3. Turn on the debugger

Click **Relay**, open **Device**, and tick **Let a debugger attach**.

![The debugger, on](images/tut-dbg-on.png)

The board restarts with its debug port open. **Hold at start**, ticked first,
keeps it at its first instruction until the debugger lets it go, for a fault
during boot. The verb is `node.debug`.

## 4. Copy the settings for your editor

Press **Copy for VS Code** or **Copy for VSCodium**. They differ because each
editor uses its own debugger extension:

| editor | extension |
|---|---|
| VS Code | C/C++, by Microsoft |
| VSCodium | Native Debug, by WebFreak |

Paste them into `configurations` in `.vscode/launch.json`, and put the name of
your build where it says `YOUR_ENV`: here, `Heltec_v3_repeater`.

![The settings, pasted](images/tut-dbg-launch.png)

## 5. Set a breakpoint

Open `examples/simple_repeater/MyMesh.cpp`, find `allowPacketForward`, and click
beside the line number of its first line. Press **F5**.

`allowPacketForward` runs each time the repeater hears a packet it could pass
on. It answers yes or no.

## 6. Send something

Back in MeshBench, click **Companion A**, open **Messages**, type something and
press **Send**. The board hears it, reaches your line, and stops.

![Stopped on the line that decides](images/tut-dbg-stop.png)

The left side has the packet, the settings it is being judged by, and the calls
that led there. **F10** goes a line at a time, **F11** goes into a call, and
**F5** carries on.

**The whole mesh waits while you look.** Nothing times out and nothing is
missed: when the board carries on, so does everything else.

## When it does not work

| what you see | what to do |
|---|---|
| `is not running firmware, so there is nothing to debug` | press Play first |
| the breakpoint is hollow | `firmware.elf` is from another build. Build again, and put the new `firmware.bin` on the board |
| Native Debug says it could not get threads, or a stack trace | nothing is wrong: it asked while the board was running. Close the notice |
| the debugger cannot be found | PlatformIO keeps it in its own folder. Put the whole path in the settings: `~/.platformio/packages/tool-xtensa-esp-elf-gdb/bin/xtensa-esp32s3-elf-gdb`, with your home folder in place of `~` |

An nRF52 board's debug port is reachable from the rest of your network while it
is on. Turn it off when you finish. [Attaching a
debugger](firmware-development.html#attaching-a-debugger) covers nodes that run
on this computer, and driving it all from a script.

# When your build crashes

A board that crashes restarts by itself within a second or two. Its screen comes
back and it answers its console, so it can look healthy while it loses every
message. This puts a faulty build on an emulated board, finds out what happened,
and goes back to the build that worked.

It takes about five minutes. You need a build of your own: [Auto-reload when you
build](tutorial-auto-reload.html) shows how to load one.

## 1. Start from a mesh that works

Press **New bench** and choose **Hidden terminal**. Click **Relay**, set **Runs
on** to **Heltec V3** and **Build** to a release, and press **Play**. Everything
between the two companions goes through this board.

## 2. Put your build on it

With the mesh still playing, change **Build** to yours. The board restarts on it
and keeps its settings.

Then make it do the thing you changed. Here the change is in how a repeater
passes packets on, so send a message from **Companion A**.

## 3. See what happened

Click **Relay**.

![Relay has crashed once, with what it printed, and two buttons](images/tut-crash-note.png)

The note gives the line the board printed and how many times it has crashed. If
the count goes up while nothing is happening, the fault is on a path the firmware
takes at every start.

**The mesh also works as a test here.** The message never reached **Companion C**.

## 4. Read the whole report

Open **Console**.

![The panic, the registers and the backtrace](images/tut-crash-report.png)

Three things in it are worth reading:

| line | what it says |
|---|---|
| `Guru Meditation Error` | the kind of fault. `LoadProhibited` and `StoreProhibited` are a read or a write through a bad pointer |
| `EXCVADDR` | the address it tried to use. `0x00000000` is a pointer nobody set |
| `Backtrace` | where it was, innermost first |

Press **Copy the report** in the note, and give the first few addresses of the
backtrace to the compiler's `addr2line`, with the `.elf` from the same build:

```
xtensa-esp32s3-elf-addr2line -pfiaC -e .pio/build/Heltec_v3_repeater/firmware.elf \
    0x420bd281 0x420086ed
```

```
MyMesh::allowPacketForward(mesh::Packet const*) at examples/simple_repeater/MyMesh.cpp:565
mesh::Mesh::routeRecvPacket(mesh::Packet*) at src/Mesh.cpp:347
```

PlatformIO keeps that program in
`~/.platformio/packages/toolchain-xtensa-esp32s3/bin`. To look at the variables as
well, [stop the firmware on a breakpoint](tutorial-debugging.html) at that line.

## 5. Go back

Press **Go back to** in the note. The board is given the build it ran before, and
the rest of the mesh carries on.

![The next message arrives](images/tut-crash-back.png)

Send another message to be sure.

## When it does not work

| what you see | what to do |
|---|---|
| no note, but the board keeps starting again | a release build often has its log turned off. MeshBench says the board **has restarted itself** after three quick restarts |
| no **Go back to** button | the node has only had the one build. Choose another under **Build** |
| a published release crashes | the fault may be in how MeshBench emulates that board. Copy the report into an issue |
| an nRF52 board goes quiet | it prints nothing when it stops. Use [a breakpoint](tutorial-debugging.html) |

From a script, `nodes.stats` has the same `crash` for each node, and
`node.previous_firmware` goes back.

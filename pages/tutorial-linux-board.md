# Run a Raspberry Pi build

MeshCore can be built as a program for a Linux computer with a LoRa radio on its
SPI pins, such as a Raspberry Pi with an SX1262 HAT. MeshBench runs that same
file in a mesh, with no Raspberry Pi and no radio: it answers the program's radio
pins, its SPI device and its clock.

It takes about five minutes, plus the build.

## 1. Build the program

The Linux port is not in a MeshCore release. It is
[pull request 4093](https://github.com/meshcore-dev/MeshCore/pull/4093), and any
program that drives an SX1262 through `spidev` is run the same way. In a checkout
of it:

```
pio run -e linux_repeater_
```

The result is `.pio/build/linux_repeater_/program`.

**Build it for the processor in this computer.** A program made on a Raspberry Pi
is for ARM and does not start on an ordinary PC. The source is the same.

## 2. Load it

Open **Network › Firmware library**, press **Add your own › Browse…**, and choose
the program.

![The program read as a repeater for this computer, with a label typed in](images/tut-linux-import.png)

Its application is read from the folder it was built in. Give it a label you will
recognise, clear **Pin to matching nodes** so that it goes nowhere yet, and press
**Import**.

## 3. Say that it is for a Linux board

Press **Details** beside it and tick **Linux program**.

![Linux program ticked, with the arguments, the SPI device, the GPIO chip and the four pins](images/tut-linux-details.png)

The fields start as MeshCore's port expects them, and it is told its pins on its
command line, so for that program there is nothing to change. A program with its
pins written into it needs the same ones here:

| field | what it is |
|---|---|
| **SPI device** and **GPIO chip** | the paths the program opens |
| **DIO1**, **BUSY**, **NSS**, **RESET** | the lines it drives the radio on |
| **Arguments** | its command line. Names in braces are filled in for each node |

Press **Save**, then **Done**.

## 4. Give it to a node

Press **New bench** and choose **Hidden terminal**. Click **Relay** and choose your
label under **Build**. Press **Play**.

![The relay running the Linux program](images/tut-linux-running.png)

**Own wiring** gives this one node other pins, for two HATs in one mesh.

## 5. Try it

Open **Console**, type `ver` and press Enter.

![The program answers with its version](images/tut-linux-console.png)

Then send a message from **Companion A**. It reaches **Companion C** through the
Linux program.

## On Windows and a Mac

The program runs in a small Linux virtual machine, which MeshBench starts by
itself. **Settings › This computer** lists the two parts it needs, with a
**Download** button beside whichever is missing. An Intel Mac cannot run it.
[More about the virtual machine](meshbench-3.html).

There the program has to be a Linux one for x86-64, whatever the computer is, and
**Linux program** is ticked already when it arrives.

## When it does not work

| what you see | what to do |
|---|---|
| **built for arm64, and this computer is x86-64** | build it on this computer, or on another with the same processor |
| **the Linux virtual machine that runs Linux programs is x86-64** | build it on an x86-64 Linux computer |
| **choose the application it is** | the file is not in its build folder. Pick one under **Application** |
| it stops at once, or hears nothing | the program has its pins written into it. Put those four in the fields |
| **a Linux build needs libmeshbench-preload.so** | press **Download** beside the chip model in **Settings › This computer** |

From a script, `firmware.update` takes `linux` with the same fields, and
`node.linux` sets one node's own.

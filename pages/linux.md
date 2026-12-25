# MeshBench on Linux, step by step

This page goes from the download to a running mesh, then to a phone and a USB
board. It covers any 64-bit distribution with glibc 2.35 or newer: Ubuntu 22.04,
Debian 12, Fedora, Arch and later.

## 1. Install it

**Debian and Ubuntu.** Download the `.deb` from the
[download page](https://meshbench.github.io/download/), then:

```console
sudo apt install ./meshbench_*_amd64.deb
```

It installs WebKitGTK, which draws the window, along with it.

**Any other distribution.** Download the `.AppImage`, then make it executable and
run it:

```console
chmod +x meshbench-*.AppImage
./meshbench-*.AppImage
```

In a file manager the same thing is **Properties > Permissions > Allow
executing**, then a double-click. The AppImage carries its own WebKitGTK.

**compact** fetches an emulator when a board first needs one. **bundled** carries
the emulators already and is about four times the size.

## 2. Start it

The `.deb` puts **MeshBench** in the applications menu. It starts on six
questions, with a shipped network of 58 nodes behind them.

![The first start: What do you want to find out?](images/linux-first-start.png)

The chip in the top bar reads **56 nodes missing a build**, because no firmware
has been downloaded yet. Press **Play**, then **Download and play**. The run
starts once everything has landed.

![What the run needs, with its size](images/v3-needs-tools.png)

[Your first simulation](first-simulation.html) carries on from here.

## 3. Let a phone in

A MeshCore app on a phone reaches a companion node over Wi-Fi.

1. Pick a companion, open its **Connect** controls and press **Phone or computer, over
   Wi-Fi**.
2. Type the address it shows into the app. The phone has to be on the same
   network.

Where a firewall is on, it blocks the phone and nothing asks. The number after
the colon in the address is the port to open, and it changes each time a node is
served:

| Firewall | Command |
|---|---|
| ufw (Ubuntu, CachyOS) | `sudo ufw allow PORT/tcp` |
| firewalld (Fedora) | `sudo firewall-cmd --add-port=PORT/tcp` |

A phone over Bluetooth needs neither: see
[Bluetooth](usb-bluetooth.html#bluetooth).

## 4. Plug in a board over USB

Nothing has to be installed: the driver is part of the Linux kernel.

1. Open a network, then **Full > Connect > Plug in a blank board**. Choose the
   board and press **Power it up blank**. A board that needs something first
   offers it, and **Download and power up** fetches it.
2. Press **Plug it in**. The desktop asks for your password, because attaching a
   USB device is an administrator's job.
3. The panel names the port: `/dev/ttyACM0` for a board with its own USB, or
   `/dev/ttyUSB0` for one with a USB serial chip.
4. Open the [MeshCore web flasher](https://flasher.meshcore.io/) in Chrome or
   another Chromium browser. Choose the board and the firmware, tick **Erase
   device** on an ESP32, press **Flash!** and pick the port that starts with
   **MeshBench Blank**.
5. A board with its own USB starts by itself. For a Heltec V3 or a T-Beam, press
   **Press its reset button**.

![The blank board panel, ready to plug in](images/linux-usb-ready.png)

## When something goes wrong

| What happens | What to do |
|---|---|
| The browser lists the port but cannot open it | the account is not allowed to use serial ports. Run `sudo usermod -aG dialout $USER` (`uucp` in place of `dialout` on Arch), then sign out and in |
| A Flatpak or Snap browser lists no port | those run sealed off from devices. Use the browser from the distribution's own packages |
| **This Linux kernel came without its USB/IP driver** | the kernel was updated and the computer not restarted since, or it leaves the driver out. Restart it. On Ubuntu's cloud kernels, `sudo apt install linux-modules-extra-$(uname -r)` adds it |
| **Plugging in needs the system's password prompt (pkexec)** | install the `polkit` package (`policykit-1` on older Debian and Ubuntu). A bare window manager also needs a polkit agent running to show the prompt |
| The plain `.tar.gz` does not open a window | start it with `start-meshbench.sh`, which names the libraries that are missing and the command that installs them |
| The window opens and stays black | no usable graphics driver: install the distribution's Mesa or vendor package |

## Remove it

`sudo apt remove meshbench`, or delete the AppImage. Saved networks and downloads
are left, so installing again finds them. The
[table of where files are kept](getting-started.html#where-files-are-kept) lists
what to delete to leave nothing behind.

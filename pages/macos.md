# MeshBench on a Mac, step by step

This page goes from the download to a running mesh, then to a phone, on a Mac
with an Apple chip (M1 or later). There is no build for Intel Macs.

## 1. Install it

1. Open the [download page](https://meshbench.github.io/download/) and take the
   `.dmg`. **compact** fetches an emulator when a board first needs one.
   **bundled** carries the emulators already and is about four times the size.
2. Open it. The window has MeshBench on the left and an Applications folder on
   the right: drag the one onto the other.
3. Eject the disk image. MeshBench started from inside it stops when it is
   ejected.

With Homebrew, `brew install --cask meshbench` does the same.

## 2. Allow it the first time

MeshBench is not signed with an Apple developer certificate yet, so macOS refuses
to open it once.

1. Open **MeshBench** from Applications. macOS says it cannot be opened, or that
   it is damaged. It is neither: it is unsigned. Press **Done**.
2. Open **System Settings > Privacy & Security** and scroll down to the line about
   MeshBench. Press **Open Anyway**, and enter your password.
3. Press **Open Anyway** once more. macOS remembers it from then on.

Where that line does not appear, this clears the mark the browser put on the
download:

```console
xattr -dr com.apple.quarantine /Applications/MeshBench.app
```

## 3. Start it

MeshBench starts on six questions, with a shipped network of 58 nodes behind
them.

![The first start: What do you want to find out?](images/macos-first-start.png)

The chip in the top bar reads **56 nodes missing a build**, because no firmware
has been downloaded yet. Press **Play**, then **Download and play**. The run
starts once everything has landed.

![What the run needs, with its size](images/v3-needs-tools.png)

[Your first simulation](first-simulation.html) carries on from here.

## 4. Let a phone in

A MeshCore app on a phone reaches a companion node over Bluetooth or Wi-Fi. Pick a
companion and open its **Connect** tab.

**Bluetooth.** Press **Phone, over Bluetooth**. macOS asks once whether MeshBench
may use Bluetooth: press **Allow**. The node then appears in the app's list of
devices under the name the tab shows.

**Wi-Fi.** Press **Phone or computer, over Wi-Fi** and type the address the tab
shows into the app. The phone has to be on the same network. Where the Mac's
firewall is on, macOS asks whether to accept incoming connections: press
**Allow**.

![The Connect tab of a companion: Phone, over Bluetooth, and Phone or computer, over Wi-Fi](images/macos-connect.png)

## 5. In place of USB

macOS has no way to attach a virtual USB device, so a simulated board cannot be
plugged in on a Mac, and a web flasher cannot see one. A MeshCore app on the same
Mac connects in either of these ways:

- **Phone or computer, over Wi-Fi**, at the address the tab shows.
- **Computer, over a serial port**. The tab names the port, for programs that take
  a path. Browsers do not list it.

To put a firmware file on a board without USB, press **Add your own > Browse…** in the
[firmware library](firmware-library.html#getting-a-build-in-from-outside).

## When something goes wrong

| What happens | What to do |
|---|---|
| **MeshBench is damaged and can't be opened** | it is unsigned, not damaged: see step 2 |
| **Open Anyway** is not there | open MeshBench once first. The line stays for about an hour after macOS refuses it |
| Bluetooth says it has not been allowed | **System Settings > Privacy & Security > Bluetooth**, and turn MeshBench on |
| A phone cannot connect over Wi-Fi | **System Settings > Network > Firewall > Options**, and set MeshBench to allow incoming connections |

## Remove it

Drag **MeshBench** from Applications to the Bin, or run `brew uninstall --cask
meshbench`. Saved networks and downloads are left, so installing again finds them:

| | Where |
|---|---|
| Settings and saved networks | `~/Library/Application Support/meshbench` |
| Downloads | `~/Library/Caches/meshbench` |

Delete both folders to leave nothing behind.

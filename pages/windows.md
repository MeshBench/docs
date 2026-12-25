# MeshBench on Windows, step by step

This page goes from the download to a running mesh, then to a phone and a USB
board, on Windows 10 or 11.

## 1. Download it

Open the [download page](https://meshbench.github.io/download/) and take the
`.msi`. **compact** fetches an emulator when a board first needs one.
**bundled** carries the emulators already and is about four times the size.

## 2. Install it

1. Open the file. The installer is not signed yet, so Windows shows **Windows
   protected your PC**. Press **More info**, then **Run anyway**.

   ![SmartScreen: More info, then Run anyway](images/windows-smartscreen.png)

2. Press **Next**, keep the folder or choose another, press **Next** again, then
   **Install**.

   ![The first and last pages of the setup wizard](images/windows-setup.png)

3. Windows asks whether to allow the app to make changes. Choose **Yes**.
4. Press **Finish**. MeshBench is in the Start menu.

No command window opens at any point, in the installer or in MeshBench.

## 3. Start it

Open **MeshBench** from the Start menu. It starts on six questions, with a
shipped network of 58 nodes behind them.

![The first start: What do you want to find out?](images/windows-first-start.png)

The chip in the top bar reads **56 nodes missing a build**, because no firmware
has been downloaded yet. Press **Play**, then **Download and play**. The run
starts once everything has landed.

![What the run needs, with its size](images/v3-needs-tools.png)

[Your first simulation](first-simulation.html) carries on from here.

## 4. Let a phone in

A MeshCore app on a phone reaches a companion node over Wi-Fi.

1. Pick a companion, open its **Connect** controls and press **Phone or computer, over
   Wi-Fi**.
2. The first time, **Windows Defender Firewall** asks about MeshBench. Tick the
   network this computer is on and press **Allow access**. Windows counts most
   home Wi-Fi as public unless it has been changed, so tick **Public networks**
   when unsure.
3. Type the address it shows into the app. The phone has to be on the same
   network.

Pressing **Cancel** at that question blocks phones from then on, and Windows does
not ask again. The Connect controls say so, and **Let phones in** puts it right.
Windows asks for permission once.

![Windows Firewall is keeping phones out, with the button that lets them in](images/windows-firewall-card.png)

Apps on this computer connect without any of this. So does a phone over
Bluetooth: see [Bluetooth](usb-bluetooth.html#bluetooth).

## 5. Plug in a board over USB

[USB on Windows, step by step](usb-bluetooth.html#usb-on-windows-step-by-step)
covers the driver, the COM port and a web flasher. The driver is needed once.

## When something goes wrong

| What happens | What to do |
|---|---|
| The window does not open on Windows 10 | install the [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), which draws the window. Windows 11 has it |
| A phone cannot connect over Wi-Fi | open the node's **Connect** controls. It says when the firewall is in the way. Check too that the phone is not on a guest network |
| The address shown is not one the phone can reach | it shows this computer's address on the local network, ahead of a VPN's. With no local network it has only the others to show: connect to the same Wi-Fi as the phone, then press the button again |
| A board says it needs something first | press **Download**. The board starts by itself afterwards |
| An emulated ESP32 board runs slowly | it runs on one processor core. On a laptop it can run at a tenth of real speed, and the top bar shows the speed it is reaching |

If the window closes by itself or never opens, the reason is in
`%LOCALAPPDATA%\meshbench\meshbench-error.log`. Started from a terminal,
`meshbench3 -version` and any error print there.

## Remove it

**Settings > Apps > Installed apps > MeshBench > Uninstall**. Saved networks and
downloads are left, so installing again finds them:

| | Where |
|---|---|
| Settings and saved networks | `%APPDATA%\meshbench` |
| Downloads | `%LOCALAPPDATA%\meshbench` |

Delete both folders to leave nothing behind. The USB driver is its own entry in
the same list, named **USBip**.

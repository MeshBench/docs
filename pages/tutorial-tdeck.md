# Develop on a T-Deck without one

Build your own firmware in your usual editor, upload it to a simulated LilyGO
T-Deck over USB, use it with the mouse and keyboard, and stop it on a
breakpoint.

**You need** a PlatformIO project with a T-Deck build, and Linux or Windows.
WADAMESH is the example here. It takes about twenty minutes, plus the first
build.

macOS cannot attach a virtual USB board. There, use
[Auto-reload when you build](tutorial-auto-reload.html).

## 1. Put a T-Deck on the bench

1. Press **New bench**, choose **Breadboard**, and pick **T-Deck to a phone**.
   It has a T-Deck, a repeater, and a companion with a phone app.
2. Press **Play**. The T-Deck needs an emulator, which MeshBench offers to
   download the first time.

## 2. Plug it into this computer

1. Click **T-Deck** and open **Connect**.
2. Press **Computer, plugged in over USB**, then **Plug it in**. Linux asks for
   your password. Windows needs a driver
   [once](usb-bluetooth.html#2-get-the-usb-driver).

The board then says which port it is on: `/dev/ttyACM0` on Linux, or a COM port
such as `COM5` on Windows.

![The T-Deck, plugged in, with its port named above it](images/tut-tdeck-plugged.png)

## 3. Set the upload port

In `platformio.ini`, under the T-Deck build, add the port:

```ini
upload_port = /dev/ttyACM0
```

![The port in platformio.ini](images/tut-tdeck-port.png)

It is the only change the project needs.

## 4. Build and upload

Run the command you would for a real T-Deck, with the name of your own build:

```console
pio run -e LilyGo_TDeck_companion_radio_touch -t upload
```

The board restarts on what was written, and the bench calls the build *flashed
over USB*.

## 5. Use it

Click the T-Deck's screen to touch it, then type on your own keyboard. The arrow
keys roll its trackball, and Shift+Enter clicks it. A message
sent from it goes through the repeater to the phone, and the phone can answer.

![A message from the T-Deck on the phone, and the answer](images/tut-tdeck-message.png)

## 6. Stop on a breakpoint

1. With the T-Deck chosen, open **Device** and tick **Let a debugger attach**.
   The board restarts.
2. Press **Copy for VS Code** or **Copy for VSCodium**, and paste into
   `configurations` in `.vscode/launch.json`. Put the name of your build where it
   says `YOUR_ENV`.
3. Click beside a line number to set a breakpoint, and press **F5**.
4. Use the T-Deck until it reaches that line.

![Stopped on the line behind the Flood button](images/tut-tdeck-stop.png)

The whole mesh waits while you look. **F5** carries on.

## If it goes wrong

| What you see | Do this |
|---|---|
| No port appears | check that the panel says **Plugged in** |
| The upload cannot open the port | close any serial monitor that has it open |
| The breakpoint is on the wrong line | build and upload again, so the file being debugged is the one running |

## Next

- [Stop firmware on a breakpoint](tutorial-debugging.html) has the debugger in
  full.
- [Connecting over USB and Bluetooth](usb-bluetooth.html)

From a script: `bench.serve` with `kind` set to `usb`, `usb.plug`, `node.debug`.

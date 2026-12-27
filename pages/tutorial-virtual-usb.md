# Flash a simulated board from a web flasher

Power up a blank board, plug it into this computer, and flash it from the
MeshCore web flasher in the browser, as you would a real one.

**You need** Linux or Windows, and Chrome or Edge. It takes about ten minutes.
macOS cannot attach a virtual USB board.

## 1. Power up a blank board

1. Open any network and choose **Connect**, **Plug in a blank board**.
2. Choose the board. A RAK 4631 is the example here.
3. Press **Power up**. The board arrives with nothing but its bootloader.

## 2. Plug it in

Press **Plug it in**. Linux asks for your password. On Windows, the first time,
the panel offers **Get USB driver** instead:
[the driver, step by step](usb-bluetooth.html#2-get-the-usb-driver).

The panel turns to **Plugged in** and names the port.

![Plugged in: this computer sees the board as a USB serial device](images/tut-usb-plugged.png)

## 3. Flash it

1. Press the link to the MeshCore web flasher in the panel.
2. Choose the same board, then **Repeater**.
3. A RAK 4631 needs **Enter DFU mode** first. An ESP32 board needs **Erase
   device** ticked.
4. Press **Flash!**, and choose the port that starts with **MeshBench**. The
   browser asks for it twice.

![The browser's list of ports](images/usb-port-picker.png)

An ESP32 board then needs its reset button: press **Press its reset button** in
the panel.

## 4. Set it up

Press **Configure via USB** in the flasher. MeshCore's own setup page opens on
the board you flashed. Give it a name and press **Save settings**.

![MeshCore's setup page, reading the simulated board](images/tut-usb-configure.png)

## 5. Keep the build

Back in MeshBench, the panel says the board has started. Press **Keep it in the
library** to use what was flashed on other nodes.

![The panel, with the build kept](images/tut-usb-kept.png)

## If it goes wrong

| What you see | Do this |
|---|---|
| The browser lists no port | check that the panel says **Plugged in**, and that nothing else has the port open |
| **Failed to connect** in the flasher | press **Retry**, or unplug the board in the panel and plug it in again |
| Another flasher is wanted | any that uses the browser's USB works the same way |

## Next

- [Develop on a T-Deck](tutorial-tdeck.html) uploads from an editor.
- [Connecting over USB and Bluetooth](usb-bluetooth.html) has every board and
  system.

From a script: `usb.blank`, `usb.plug`, `usb.state`.

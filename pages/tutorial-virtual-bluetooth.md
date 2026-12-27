# Pair with a board over virtual Bluetooth

Run a board's own Bluetooth firmware, read the PIN off its screen, and connect
to it. MeshBench plays the phone, so this computer needs no Bluetooth.

**You need** any network with a companion in it. It takes about ten minutes, and
works the same on Linux, Windows and macOS.

## 1. Give a node a Bluetooth build

1. Choose **File**, **Settings**, **Firmware**.
2. Pick the board. A Heltec V3 is the example here.
3. Under **Companion**, find the build marked for Bluetooth and press
   **Download**.
4. Press **Use on…** and tick the node.

## 2. Press Play

The board starts its own firmware in an emulator, which MeshBench offers to
download the first time.

## 3. Read the PIN

Click the node and open **Device**. Its screen shows six digits.

![The board's screen, with its PIN](images/tut-bt-pin.png)

A dark screen has gone to sleep. Press the board's button, under the screen, to
wake it.

## 4. Connect

Open **Connect**, type the PIN and press **Connect**. The board checks it and
encrypts the link, as it does for a phone.

![Connected over Bluetooth, and paired](images/tut-bt-paired.png)

## 5. Send a message

Open **Messages**, type something and press **Send**. It goes in over Bluetooth
and out over the board's radio.

## If it goes wrong

| What you see | Do this |
|---|---|
| No card with a PIN box | the build has no Bluetooth. Choose one that has |
| The connection waits | the run is paused. Press **Play** |
| The PIN is refused | read it again: a board can choose a new one each time it starts |

## Next

- [Connect your phone over Bluetooth](tutorial-phone-bluetooth.html) uses a real
  phone.
- [Update a board over Bluetooth](tutorial-bluetooth-update.html)
- [A board's own Bluetooth](app-development.html#a-board-x27-s-own-bluetooth)

From a script: `bluetooth.connect`, `bluetooth.state`.

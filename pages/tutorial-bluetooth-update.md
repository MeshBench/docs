# Update a board over Bluetooth

An nRF52 board, such as a RAK4631, a Heltec T114 or a SenseCAP Solar P1, takes
new firmware over Bluetooth from a phone. This does it on an emulated RAK4631,
through the bootloader its maker ships.

It takes about ten minutes, and half of that is the sending. An ESP32 board
is updated [over Wi-Fi](tutorial-wifi-update.html) instead.

## 1. Get the newer release

From [MeshCore's releases](https://github.com/meshcore-dev/MeshCore/releases),
download the repeater for your board. Each nRF52 board has two files:

| file | what it is for |
|---|---|
| `RAK_4631_repeater-v1.19.0-….zip` | an update over Bluetooth. **This is the one** |
| `RAK_4631_repeater-v1.19.0-….uf2` | dragged onto the board over a USB cable |

## 2. Start with a repeater to update

Press **New bench** and choose **Hidden terminal**. Click **Relay**, set **Runs
on** to **RAK4631** and **Build** to an older release, and press **Play**.

Open **Console**, give it a name, and see which version it runs:

```
set name Hilltop
ver
```

## 3. Open Connect

Open **Connect**. The board's Bluetooth card has **Update over Bluetooth…**.

![The board's Bluetooth card](images/tut-btota-card.png)

Where it says **Fetch the bootloader** instead, press that, then restart the
node. The bootloader is the program that takes the update, and it comes from the
board's maker.

## 4. Send the newer release

Press **Update over Bluetooth…** and choose the `.zip` from step 1. The card
shows how much has been sent and how long is left.

![An update part way through](images/tut-btota-sending.png)

On a real board, a phone does this step. For a repeater, type `start ota` in its
console, then send the same `.zip` from Nordic's DFU app.

## 5. Reset the board

The card says **Updated over Bluetooth** once the bootloader has checked the
whole image. Press **Reset the board**. Its USB console stays quiet until then,
as it does on a real board.

## 6. Check that it worked

Open **Console** and type `ver`, then `get name`.

![The new version, with the board's name kept](images/tut-btota-done.png)

The version is the new one, and the name is as it was.

## When it does not work

| what you see | what to do |
|---|---|
| **Update failed** part way | the board waits in its bootloader with no firmware, as a real one does. Send the update again |
| **is not an update package** | the file is the `.uf2`. Choose the `.zip` |
| a board with no Bluetooth card | it is an ESP32 board, or its build is for this computer rather than for a board |
| **MeshBench has no bootloader for a … yet** | that board's maker publishes none, so it takes no update over Bluetooth here |
| the sending stands still | the run is paused. Press **Play** and it carries on |

A bootloader or SoftDevice can be updated the same way. That, and signed Nordic
packages, are described under
[Updating a board over Bluetooth](app-development.html).

From a script, `bluetooth.update` sends a package and `bluetooth.state` says how
far it has got.

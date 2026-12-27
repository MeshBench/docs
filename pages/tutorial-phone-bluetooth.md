# Connect your phone over Bluetooth

Connect the MeshCore app on your own phone to a simulated node, and send a
message across a simulated mesh.

**You need** a phone with the MeshCore app, and a computer with Bluetooth. It
takes about five minutes.

## 1. Press Play

Open any network with a companion in it and press **Play**. A companion is the
node a phone app talks to.

## 2. Offer the node to phones

1. Click the companion and open **Connect**.
2. Press **Phone, over Bluetooth**.

![Advertised, with no phone connected yet](images/tut-phone-waiting.png)

On a Mac, macOS asks once whether MeshBench may use Bluetooth. Press **Allow**.

## 3. Connect the phone

In the MeshCore app, look for the node the way you would for a real radio.

| MeshBench runs on | The phone sees |
|---|---|
| Linux or macOS | `MSIM-` and the node's name |
| Windows | the computer's own Bluetooth name |

**Connected now** turns green when the phone is on.

## 4. Send a message

Send one from the phone. The timeline shows it cross the mesh, hop by hop.

![The phone is connected, and its message is on the timeline](images/tut-phone-sent.png)

## 5. Finish

Press **Drop them**. The phone loses the node, as if it had been switched off.

## If it goes wrong

| What you see | Do this |
|---|---|
| The phone does not list the node | turn the phone's Bluetooth off and on, and search again |
| The app shows an old name | the phone remembers it. Forget the device in the phone's settings |
| The computer has no Bluetooth | use Wi-Fi: [Connect an app over Wi-Fi or serial](tutorial-connect-app.html) |

## Next

- [Pair with a board over virtual Bluetooth](tutorial-virtual-bluetooth.html)
  needs no phone.
- [Over Bluetooth](app-development.html#over-bluetooth) has the detail.

From a script: `bench.serve` with `kind` set to `ble`, and `bench.drop`.

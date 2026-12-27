# Update a repeater over Wi-Fi

An ESP32 repeater can be given new firmware without a cable: `start ota` makes it
run a Wi-Fi network and an update page of its own. This does it on an emulated
Heltec V3, with the board's real update page, so that the first time is not at
the top of a mast.

It takes about five minutes.

## 1. Get the newer release

From [MeshCore's releases](https://github.com/meshcore-dev/MeshCore/releases),
download the repeater for your board. Each has two files:

| file | what it is for |
|---|---|
| `Heltec_v3_repeater-v1.19.0-….bin` | an update. **This is the one** |
| `Heltec_v3_repeater-v1.19.0-…-merged.bin` | the whole flash, for a USB cable. The update page cannot use it |

## 2. Start with a repeater to update

Press **New bench** and choose **Hidden terminal**. Click **Relay**, set **Runs
on** to **Heltec V3** and **Build** to an older release, and press **Play**. Wait
for its screen to come on.

## 3. Type start ota

Open **Console**, type `ver` and press Enter to see where it starts from. Then
type `start ota`. The board answers with the address of its page:

```
  -> Started: http://192.168.4.1/update
```

## 4. Open its page

Open **Connect**. The board's card says **Running its own network, MeshCore-OTA**.

![The board running its own network, with Open web page](images/tut-wifi-page.png)

Press **Open web page**. On a real board you join the network called MeshCore-OTA
first, on a phone or a laptop. MeshBench brings the page to this computer's
browser instead, and leaves its own Wi-Fi alone.

## 5. Send it the update

Leave **Firmware** selected, press **Choose file** and pick the file from step 1.
It is sent as soon as it is chosen.

![The board's update page](images/tut-wifi-updater.png)

**The page stops at 100% and says nothing more.** That is the end of it: the
board restarts before it answers the browser, and a real one does the same. Close
the page.

## 6. Check that it worked

Back in **Console**, type `ver` once the board has started again, and `get name`.

![The new version, with the board's name kept](images/tut-wifi-done.png)

The version is the new one, and the name and settings are as they were.

The bench goes on naming the build it was given. What the board runs is on its
own flash, as `ver` says. **Wipe…** puts it back to the build under **Build**.

## When it does not work

| what you see | what to do |
|---|---|
| **Wi-Fi off** on the card | the board has not started its network. Type `start ota` again |
| the page does not open | the board has restarted, which ends its network. Type `start ota` again |
| the old version after the update | the file was the `merged` one, or is for another board |
| no Wi-Fi card under **Connect** | the board has no Wi-Fi. An nRF52 board is updated over Bluetooth instead |
| **No Wi-Fi in this emulator** | press **Get newest emulator** |

Wi-Fi also carries [an app to a Wi-Fi companion, and an observer's reports to a
broker](app-development.html). From a script, `wifi.state` answers with the
address of the page.

# Change a board's bootloader

An nRF52 board starts in its bootloader, and the bootloader takes its updates.
[OTAFIX](https://github.com/oltaco/Adafruit_nRF52_Bootloader_OTAFIX) is one many
MeshCore owners install, because it makes updates over Bluetooth more reliable.
This puts it on an emulated RAK4631, starts MeshCore behind it, and puts the
maker's bootloader back.

It takes about fifteen minutes, and most of that is the sending.

## 1. Get the bootloader

From [OTAFIX's
releases](https://github.com/oltaco/Adafruit_nRF52_Bootloader_OTAFIX/releases),
download the `.zip` for your board. For a RAK4631 it starts
`wiscore_rak4631_board_bootloader-` and ends `_s140_6.1.1.zip`.

The last part is the version of Nordic's Bluetooth, the SoftDevice, that comes
with it. MeshCore's builds are made for one version, so keep to the one your board
already has. Step 3 says which that is.

## 2. Start with a board

Press **New bench** and choose **Hidden terminal**. Click **Relay**, set **Runs
on** to **RAK4631**, choose a build, and press **Play**.

## 3. See what it holds

Open **Device** and find **Beneath the application**.

![What the board starts with](images/tut-boot-before.png)

| line | what it says |
|---|---|
| Bootloader | the name it gives itself |
| SoftDevice | the version of Nordic's Bluetooth with it |
| Came from | the maker, or an update |
| Takes updates | the kind of `.zip` to send it |

## 4. Send the new bootloader

Open **Connect**, press **Update over Bluetooth…**, and choose the `.zip` from
step 1. It is smaller than MeshCore, and takes a few minutes.

## 5. Look again

Open **Device**. The bootloader is OTAFIX, and it came from an update.

![OTAFIX on the board](images/tut-boot-after.png)

**The board has no firmware now**, and its card under **Connect** says so. A new
bootloader arrives through the space the firmware was in, on a real board too, so
the firmware goes back on afterwards.

![New bootloader installed, and what to do next](images/tut-boot-needs.png)

## 6. Put MeshCore back on

Open **Firmware** and choose a build under **Build**. The board starts on it,
behind OTAFIX. Open **Console** and type `ver` to check.

To put it back the way a real board needs, send MeshCore's own `.zip` from
**Connect**: see [Update a board over Bluetooth](tutorial-bluetooth-update.html).

## 7. Put the maker's bootloader back

Open **Device** and press **Put the maker's back…**, then **Put it back**. The
board restarts as it left the factory, and keeps what its firmware stored.

![Putting the maker's bootloader back](images/tut-boot-back.png)

## When it does not work

| what you see | what to do |
|---|---|
| no **Beneath the application** | the board is not running, or is not an nRF52 board |
| **Update failed** | send it again. The board waits in its bootloader |
| the board does not start after step 5 | it has no firmware. Do step 6 |
| the new bootloader is not used after step 6 | the build is made for another SoftDevice. **Beneath the application** says so |

[Custom bootloaders](custom-bootloaders.html) has the quicker ways: choosing one
for a build, and flashing one over USB.

From a script, `node.bootloader` answers what the board holds,
`node.bootloader_restore` puts the maker's back, and `bluetooth.state` answers
`needs_firmware` after step 4. More is under
[What the board holds beneath the application](app-development.html).

# Run somebody else's firmware

People publish their own versions of MeshCore, and the way to find out whether
one suits you is to run it. This boots a published fork on an emulated board,
puts it in the middle of an ordinary MeshCore mesh, and sends a message through
it. The file is the one you would flash, unchanged.

It takes about five minutes.

## 1. Choose it from the library

Press **New bench** and choose **Hidden terminal**: two companions that cannot
hear each other, and a relay between them.

Open **Network > Firmware library** and choose a board on the left, here
**Heltec V3**. Everything anybody publishes for it is listed by who made it.
**Source** narrows it to one publisher.

![Every ZephCore build for a Heltec V3](images/tut-own-pick.png)

Press **Download**. The example is ZephCore, which is MeshCore on Zephyr instead
of Arduino. The other sources in the list work the same way.

## 2. Put it on a board

Press **Done** and click **Relay**. Under **Firmware**, set **Runs on** to
**Heltec V3** and **Build** to the one you downloaded. Press **Play**.

![ZephCore on the relay, with its own screen](images/tut-own-running.png)

The board draws whatever that firmware draws. It starts in about twenty seconds.

## 3. See whether it gets on with the rest

Click **Companion A**, open **Messages**, type something and press **Send**. Then
click **Companion C** and open its **Messages**.

![The message, one hop later](images/tut-own-arrives.png)

`1 hop` is the relay. The companions cannot hear each other, so a message that
arrives went through the other firmware.

From here it is a node like any other: read its **Console**, measure its
[power](tutorial-power.html), or run it beside the release you use now with
[Test a firmware branch](tutorial-firmware-branch.html).

## 4. Add a source of your own

**Sources**, at the top of the firmware library, lists where builds come from.
Press **Add a source…** and give it one of three things:

- a GitHub repository that publishes releases, as `owner/name`
- a web page that links to firmware files
- a folder on this computer. A PlatformIO checkout works as it is

![A checkout added beside the published sources](images/tut-own-sources.png)

Where a build names a board MeshBench does not know, press **Edit** on the source
and [pick the board](firmware-library.html#match-names-to-boards).

Press **See builds**, then **Download** or, for a folder, **Add**. GitHub is asked
only when you press **Check**. A folder is read every time, so a build made a
minute ago is there.

For one file, **Add your own > Browse…** is quicker. [Auto-reload when you
build](tutorial-auto-reload.html) starts from there.

## When it does not work

| what you see | what to do |
|---|---|
| a build has no **Download** button | MeshBench does not emulate that board, or the file is not a whole image. The line under it says which |
| the board starts and its screen stays blank | some firmware needs a card, or a touch, before it draws. Look at the node's **Console** and **Device** |
| nothing gets through | check **Radio** on both sides: a fork can start on a different frequency or spreading factor |
| the firmware is not MeshCore at all | it still boots, but it is not sent MeshCore's settings. [Firmware that is not MeshCore](firmware-integration.html#firmware-that-is-not-meshcore) says what to expect |

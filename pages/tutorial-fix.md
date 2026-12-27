# When something is missing or blocked

Get a run going when a download is missing or fails, find out what this computer
has, and let a phone through the Windows firewall.

**You need** any network open. It takes about five minutes.

## 1. Press Play

When something the run needs is not on this computer, **Play** lists each piece,
and which nodes wait for it. Press **Download and play**. The run starts when
everything has arrived.

## 2. Read why a download failed

A download that fails says why, on its own row.

![Two downloads that failed: this computer could not reach GitHub; is it offline?](images/tut-fix-failed.png)

| It says | Do this |
|---|---|
| **is it offline?** | connect to the internet |
| **does this network have a sign-in page?** | open a browser and sign in, as in a hotel |
| **this network's proxy…** | ask whoever runs the network to allow GitHub |
| **this computer's disk is full** | make some room |
| **GitHub is limiting how often this computer may ask** | wait up to an hour; what is already here keeps working |
| **it is not published for this computer** | press **Use …, already here** |

Then press **Try again**. What had already arrived is kept.

## 3. See what this computer has

Choose **File**, **Settings**, **This computer**. A tick is ready to use. A
circle is something not downloaded yet, with the button that fetches it.

![This computer: ticks for what is ready, and Download beside what is not](images/tut-fix-computer.png)

An emulated board needs the radio chip and the emulator for its kind. They can
be fetched here before they are needed, for a computer that will be offline.

## 4. Let a phone through, on Windows

The first time a node is opened to phones over Wi-Fi, Windows asks whether to
allow it. **Cancel** blocks phones from then on, and Windows does not ask again.

1. Pick the companion and open **Connect**.
2. Press **Let phones in**, and answer **Yes** when Windows asks for permission.

![Windows Firewall is keeping phones out, with the button that lets them in](images/windows-firewall-card.png)

The notice goes when phones can get in. On Linux and macOS, see
[Linux](linux.html) and [macOS](macos.html).

## 5. Add the USB driver, on Windows

A simulated board that plugs into Windows needs one signed driver, once. The
panel that needs it has the button that gets it:
[USB on Windows, step by step](usb-bluetooth.html#usb-on-windows-step-by-step).

## If it goes wrong

| What you see | Do this |
|---|---|
| **11 nodes missing a build**, in amber | click it, and download or choose a build |
| **is not running, so there is nothing for an app to connect to** | press **Play** first |
| **ground downloads are off** | Settings, Map and ground, and allow them |
| The phone still cannot connect | put it on the same network as this computer |

## Next

- [When something has not been downloaded](meshbench-3.html#when-something-has-not-been-downloaded) has every reason a download gives.
- [Settings](settings.html) has every page of it.

From a script: `run.needs`, `setup.check`, `resource.fetch`, `firewall.state`,
`firewall.allow`.

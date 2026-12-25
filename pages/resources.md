# What gets downloaded

MeshBench fetches things it needs and keeps them. **Settings > Resources** is
where those live: what is on the disk, how much of it there is, what terms it
arrived under, and how to remove it.

![The Resources page: emulators and bootloaders, each with its version, size and buttons](images/resources.png)

It exists because the caches are larger than people expect. Terrain for a
country runs to several gigabytes.

## Finding one

| filter | what it keeps |
|---|---|
| Search | a name |
| Board | what that board needs: its emulator, its bootloader, and the radio software an nRF52 runs on |
| Emulators, Bootloaders, Nordic radio software, Map and ground | one kind |
| Downloaded | only what is on this computer |

**Download** fetches a row (`resource.fetch`) and **Remove** deletes it
(`resource.remove`). A tool found somewhere other than MeshBench's own folder
is used from there, is not removed, and the row says where it is.

On Windows an emulator a board is running on is neither removed nor replaced:
Windows does not delete a program that is running. It is left whole, and the
refusal says to stop the boards that use it first.

## Updating one

Each release of MeshBench is written against one release of each emulator and
of the radio chip. A copy in MeshBench's own folder from another release has an
amber dot, and the row says which release is here and which is out. **Update**
replaces it with the one this MeshBench expects (`resource.fetch`; the row's
`outdated` and `installed` in `resource.list`).

![Three emulators with an amber dot, each with an Update button](images/resources-update.png)

A copy fetched before MeshBench noted releases reads *Release not known*. It may
be the right one already; updating it settles that.

A run that uses an older copy is offered the update when **Play** is pressed:

| button | what it does |
|---|---|
| Update and play | downloads it, then starts the run |
| Play without it | starts on the copy that is here, and does not ask again until MeshBench is restarted |
| Not now | leaves the run stopped |

![Update the emulator first? with Update and play, Play without it and Not now](images/update-first.png)

Windows does not let a program be replaced while it runs. An emulator that a
board is using is left whole, and the row says to stop the boards that use it.

On an older copy the run starts, and some boards may not start or answer. A tool
that came with the installer is always the right one, and one named by a setting
is left alone.

## What is listed

| | fetched | why it is here |
|---|---|---|
| Emulators | when a board first needs one | the radio chip, and what runs an ESP32, an nRF52 or a Linux board |
| Build tools | when a branch or pull request is first built | the compiler that [builds it for this computer](meshbench-3.html#testing-a-branch-or-pull-request) |
| Terrain tiles | as the map is used | height data under every link budget |
| Map tiles | as the view needs them | the map imagery itself |
| Basemap | as the map is used | the hillshaded ground under the simulation |
| Building footprints | when asked | heights and materials that stand in the way of a signal |
| Nordic SoftDevice | **only when asked** | nRF52 boards boot MBR, then SoftDevice, then MeshCore |
| Board bootloader | **only when asked** | a board boots through it, and it takes an [update over Bluetooth](app-development.html#updating-a-board-over-bluetooth); a [blank board](firmware-library.html#flashing-a-blank-board) is nothing else |

Firmware is not on this page. It has [a page of its own](firmware-library.html),
because a firmware image is a choice about what to run rather than a cost on the
disk.

## Two kinds of thing

Most of these fill themselves. Pan the map and terrain arrives; the cache is a
consequence of using the application rather than a decision anybody made. Those
rows show what they have cost and offer to remove it, and say *Arrives as you use it*, because
there is nothing to ask for out of context.

The SoftDevice and the board bootloader are the exceptions, and are fetched
**only on request**. Each is
somebody else's licensed binary, and the terms should arrive where a person sees
them rather than appear on a disk unannounced. The licence is downloaded beside
the image and shown on the row. A board does not need its bootloader to run:
without it, it boots straight into MeshCore, as a `.uf2` flashed over USB
leaves it.

## Terms

Every row can show what its contents arrived under. Terrain is Copernicus DEM
and NASA SRTM; the map imagery and the building footprints derive from
OpenStreetMap under the ODbL; the SoftDevice carries Nordic's own agreement, and each board bootloader the
licence of the repository it comes from.

Attribution is not optional and not only a courtesy: any map published from a
MeshBench simulation carries OpenStreetMap's, which is why the application draws
each layer's attribution on the map itself.

## Removing something

Remove asks twice, in place. What it deletes is a cache, so nothing is lost that
cannot be fetched again - but a terrain cache rebuilt over a metered connection
is worth thinking about first, which is why the size is on the row.

## Sizes

A measured size is stated plainly; an estimate carries a `~`. Nothing that has
not been measured is shown as zero, because a page about disk usage that prints
`0 B` for a cache it has not looked at is lying about the disk.

## From a script

The control socket carries the same operations, so a fixture-preparation script
or a CI runner can warm or clear a cache without the interface:

```
resource.list        what is on the disk, and the boards each row is for
resource.fetch       get one, as a job that can be stopped
resource.remove      delete one
resource.licence     the terms, and resource.licence.hide to put them away
```

A cache that fills itself refuses `resource.fetch` and says why, rather than
appearing to succeed. See the [control socket reference](reference-control.html).

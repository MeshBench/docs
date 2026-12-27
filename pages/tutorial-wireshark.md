# Capture to Wireshark

Wireshark is a free program that lists packets and names what is in them. This
sends a mesh's packets to it as they happen, picks out the ones that were lost,
and keeps a recording to read later.

**You need** a network with a companion in it, and Wireshark from
[wireshark.org](https://www.wireshark.org). Its installer offers a capture
driver, Npcap on Windows and ChmodBPF on macOS: accept it, because watching live
needs it. It takes about five minutes.

## 1. Send the packets across

Press **Play**. At the right of the panel under the map, choose **Record**, then
**Packets into Wireshark**. Wireshark opens, and the line at the bottom of
MeshBench says **Recording packets to 127.0.0.1:5555**: the packets go to this
computer and nowhere else.

Only what is sent from now on is caught, so send a message.

## 2. Read the list

![Wireshark: one line for each radio a packet reached](images/tut-shark-list.png)

There is one line for each radio a packet reached, so one packet sent to three
radios is three lines.

| column | what it says |
|---|---|
| **From**, **Received by** | the nodes at each end |
| **Outcome** | **accepted**, or **not demodulated** where the radio could not read it |
| **SNR** | how far the signal stood above the noise, in dB |
| **Hops** | how many repeaters the packet had been through |
| **Info** | what the packet is; the text too, on the Public channel, whose key everybody has |

## 3. Open one

Click a line, then open **MeshBench capture** and **MeshCore Protocol** below it.

![The reception: who, how strong, and at what radio settings](images/tut-shark-detail.png)

**MeshBench capture** is what the simulator knows about that reception.
**MeshCore Protocol** is the packet itself, field by field.

## 4. Keep only what was lost

Type a filter in the bar above the list and press Enter.

![The filter msim.outcome == 1 leaves the packets nobody could read](images/tut-shark-filter.png)

| filter | what it leaves |
|---|---|
| `msim.outcome == 1` | packets a radio could not read |
| `msim.snr < 0` | packets that arrived below the noise |
| `msim.from_name == "Summit Mast"` | what one node sent |
| `meshcore.hops == 2` | copies that had been through two repeaters |

## 5. Keep a recording

Press **Stop** at the bottom of the window. Choose **Record**, then **Packets to
a file…**, and give it a name. Send another message and press **Stop** again.

![Stopping a recording offers to open it](images/tut-shark-open.png)

**Open in Wireshark** opens it with the same columns. For one kept earlier,
choose **Record**, then **Open a recording…**. Opening the file from the desktop
shows bytes with no names, because Wireshark does not know the format by itself.

A recording holds node numbers rather than names. The list of which is which is
in Wireshark under **Statistics**, **Capture File Properties**.

## If it does not open

| what you see | what to do |
|---|---|
| *Wireshark is not installed, or not where this looked* | install it and choose **Packets into Wireshark** again |
| Wireshark opens and stays empty | send something: only what is sent while recording is caught. On Windows, check that Npcap is installed |

## Next

- [Read a packet](tutorial-read-packet.html) does the same inside MeshBench.
- [Debugging](debugging.html) lists every way to look inside a node.

From a script, `capture.wireshark` starts the live view, `capture.file` a
recording, `capture.stop` ends either and `capture.open` opens a recording.

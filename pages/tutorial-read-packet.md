# Read a packet

One message on a flooding mesh is many packets: the sender's, and a copy from
each repeater that passes it on. This opens one message, follows its copies, and
reads who heard each of them.

**You need** a network with a companion in it. It takes about five minutes.

## 1. Send a message

Press **Play**, click a companion, open **Messages** and send something.

## 2. Open Events

Open **Events** in the panel under the map. The newest line is at the top. Each
is one packet leaving a node, or arriving at one.

![Events: receptions that failed, in amber, with the reason for each](images/tut-packet-events.png)

Amber lines are packets that arrived and could not be read:

| it says | what happened |
|---|---|
| **floor** | too weak for this radio at this speed |
| **interference** | a stronger signal was on the air at the same time |
| **collision** | another packet overlapped it and damaged part of it |
| **receiver-busy** | the radio was already receiving another packet |
| **half-duplex** | the radio was sending, and cannot listen as it does |

Type a node's name in the search box to see its lines alone. **Hold** keeps the
list still while the run goes on.

## 3. Open the packet

Click the line that says **sent**. The packet opens in **Packet**.

| field | what it says |
|---|---|
| **From** | who put this copy on the air, and whose message it was relaying |
| **Kind** | what sort of packet it is, and how it travels |
| **Path** | the repeaters it has been through so far |
| **Heard** | how many radios read this copy, and how many missed it |
| **Copies on air** | how many times the message was sent, and how many nodes got it |

The columns beside them are what the packet carries. A message on a channel is
encrypted, and the packet does not hold the key, so its text is not shown.

## 4. Follow it to the next copy

Press **Next**. Each press opens the next packet sent, and **Path** lists the
repeaters that copy came through. **Previous** goes back.

![The copy Harbour Light sent, relaying Ana](images/tut-packet-copy.png)

On a busy network the next packet may belong to another message. **From** says
whose it is.

## 5. See who passed it on

Choose **Explain**, then **Packet**.

![Who relayed the message, and who no copy reached](images/tut-packet-who.png)

This is the whole message rather than one copy of it: who relayed it, in order,
who heard it and stayed quiet, and who it never reached.

## Next

- [Timeline and Scoreboard](tutorial-timeline.html) shows the same packets laid
  out on time.
- [Why did my message not arrive?](tutorial-lost-message.html) starts from a
  message that went missing.

From a script, `packet.open` opens a packet by its id, with `seek` to step to the
next, and `packet.journey` answers what became of a node's last message.

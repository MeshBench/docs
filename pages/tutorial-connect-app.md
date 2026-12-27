# Connect an app over Wi-Fi or serial

A MeshCore app can connect to a simulated companion as it would to a radio. This
gives a companion a network port, sends a message from a real app, reads the
answer, and then does the same over a serial port.

It takes about five minutes. The app here is
[meshcore-cli](https://github.com/meshcore-dev/meshcore-cli), MeshCore's
command-line app, because it runs on every computer. Any app that connects over
the network or a serial port works the same way.

## 1. Start with a mesh

Press **New bench**, choose **Hidden terminal**, and press **Play**. Two
companions, A and C, cannot hear each other and reach each other through Relay.

A companion can be offered to an app only while it is running.

## 2. Offer a companion over the network

Click **Companion A**, open **Connect**, and press **Phone or computer, over
Wi-Fi**. The button then shows an address.

![Companion A offered over the network, with its address](images/tut-app-port.png)

| where the app runs | what to give it |
|---|---|
| on this computer | `127.0.0.1` and the port, which is the number after the colon |
| on a phone or another computer | the whole address. Both have to be on the same network |

## 3. Send a message from the app

In a terminal, with the port from step 2:

```
meshcore-cli -t 127.0.0.1 -p 35289 public "Hello from a real app"
```

In a phone app, choose to connect over Wi-Fi or TCP, and give it the address and
the port.

Click **Companion C** and open **Messages**. The message is there, one hop away,
because Relay passed it on.

![The app's message, received by Companion C](images/tut-app-arrived.png)

## 4. Read the answer

Type an answer in **Messages** and press **Send**. Then ask the app for what has
arrived:

```
meshcore-cli -t 127.0.0.1 -p 35289 sync_msgs
```

![The app connecting, sending, and reading the answer](images/tut-app-answer.png)

The address stays open when the app disconnects, so an app can come and go as it
does with a radio.

## 5. Or give it a serial port

For an app that opens a serial port, click **Companion A**, open **Connect**, and
press **Computer, over a serial port**. The button shows the port's name.

![Companion A on a virtual serial port](images/tut-app-serial.png)

```
meshcore-cli -s /dev/pts/4 ver
```

A companion is offered one way at a time: the serial port replaces the network
one. Windows has no virtual serial port of this kind, so the button is not there.
**Computer, plugged in over USB** gives a COM port instead: see
[USB and Bluetooth](usb-bluetooth.html).

## When it does not work

| what you see | what to do |
|---|---|
| **is not running, so there is nothing for an app to connect to** | press **Play**, and wait for the node to start |
| connection refused | the port is a new one each time it is offered. Read it from the button again |
| **Windows Firewall is keeping phones out** | press **Let phones in** and answer Yes. Apps on this computer connect without it |
| a phone cannot reach the address | put it on the same network as this computer. A guest Wi-Fi network usually keeps devices apart |
| **Chat not open** in **Messages** | the companion is offered to an app. **Open** takes it back |

An app that connects over Bluetooth uses **Phone, over Bluetooth**. An emulated
board running MeshCore's Wi-Fi companion build brings its own network port: see
[A board's own Wi-Fi](app-development.html).

From a script, `bench.serve` with `kind` `tcp` or `serial` offers a companion,
and a `port` keeps the same number between runs. `bench.drop` stops it.

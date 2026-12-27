# Drive it from a script

A script does what a click does, in the window that is open, and you can watch it
happen. This one sends a message, runs ten seconds of mesh time and prints what
every node sent and heard, in Python, then in JavaScript and in Go.

**You need** MeshBench open with a network in it, and Python 3.10 or newer. It
takes about five minutes.

## 1. Install the client

```
pip install meshbench
```

The client talks to the MeshBench on this computer. It needs no account and no
network connection of its own.

## 2. Write the script

Save this as `hello.py`. Change `Ana` to the name of a companion in your network.

```python
# Send a message, then print what every node sent and heard.
from datetime import timedelta

from meshbench import Workbench

wb = Workbench.attach()   # the MeshBench window that is open
wb.sim.start()            # firmware up, clock running

wb.nodes["Ana"].console.send("public Hello from Python")
wb.sim.run(timedelta(seconds=10))    # ten seconds of mesh time

for node in wb.nodes.stats():
    print(f"{node.name:14} sent {node.sent:3}  heard {node.heard:3}")
```

| line | what it does |
|---|---|
| `Workbench.attach()` | finds the MeshBench that is open. It stays open when the script ends |
| `wb.sim.start()` | what **Play** does: waits for the links, starts the firmware, then the clock |
| `console.send` | types at that node. `public` posts to the public channel |
| `wb.sim.run` | moves the mesh's clock on ten seconds, and waits for it |

## 3. Run it

```
python hello.py
```

![The window while the script runs](images/tut-script-window.png)

The message goes out in the window as though it was typed there. Then the script
prints:

```
Summit Mast    sent   1  heard   1
Quarry Top     sent   1  heard   1
Ridgeback      sent   1  heard   1
...
```

They are the numbers in the **Nodes** tab. **No workbench is listening** means
MeshBench is not open.

## 4. The same in JavaScript

```
npm install @meshbench/client
node hello.mjs
```

```js
// The same in JavaScript.
import { Workbench } from "@meshbench/client";

const wb = await Workbench.attach();
await wb.sim.start();

await wb.node("Ana").console.send("public Hello from JavaScript");
await wb.sim.run(10_000);

for (const node of await wb.nodes.stats())
  console.log(node.name.padEnd(14), "sent", node.sent, " heard", node.heard);
await wb.close();
```

## 5. The same in Go

```
go mod init hello
go get github.com/MeshBench/meshbench
go run hello.go
```

```go
// The same in Go.
package main

import (
	"context"
	"fmt"
	"log"
	"time"

	"github.com/MeshBench/meshbench/pkg/client-go/meshbench"
)

func main() {
	ctx := context.Background()
	wb, err := meshbench.Attach(ctx)
	must(err)
	defer wb.Close()
	must(wb.Sim().Start(ctx))

	must(wb.Node("Ana").Console().Send(ctx, "public Hello from Go"))
	must(wb.Sim().Run(ctx, 10*time.Second, time.Minute))

	stats, err := wb.NodeStats(ctx)
	must(err)
	for _, node := range stats {
		fmt.Printf("%-14s sent %d  heard %d\n", node.Name, node.Sent, node.Heard)
	}
}

func must(err error) {
	if err != nil {
		log.Fatal(err)
	}
}
```

## With no window

Change `attach()` to `headless(fixture="my-network.json")` and the script starts
a MeshBench of its own with no window, and stops it at the end. That is the one
for a server or a test.

## Next

- [Turn clicks into a script](tutorial-clicks.html) writes the script for you.
- [Scripting a session](scripting.html) covers the rest, and the
  [cookbook](cookbook.html) has runnable examples.
- Every command is in the [verb reference](reference-control.html), and in the
  window under **Help**, **Script commands**.

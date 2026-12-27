# Turn clicks into a script

MeshBench keeps a history of everything done to a session, and can write it out
as Python. Do something by hand once, and a script does it again: the same
network, the same messages at the same moments.

**You need** a network that has been saved, and the Python client
(`pip install meshbench`). It takes about five minutes.

## 1. Do it once by hand

Open the network, make a change, press **Play**, send a message or two and press
**Pause**.

## 2. Open the history

Choose **Help**, then **History of this session**.

![Everything done, newest first](images/tut-clicks-history.png)

Each row is one thing that was done, with the command it is in a script. Opening
the network is one of them. Looking at things is not: only what changed something
is listed. The last 512 are kept, and a refused command is shown with the reason.

## 3. Copy it as a script

Press **Copy as a script**, and paste it into a file called `again.py`:

```python
from datetime import timedelta

from meshbench import Workbench

wb = Workbench.attach()
wb.call("project.open", "hill-country.json")
wb.call("nodes.delete", {"node": "Lakeside"})
wb.wait_idle()
wb.call("firmware.start")
wb.firmware.wait_started()
wb.call("companion.connect", {"node": "Ana", "at_ms": 4590})
wb.call("companion.send", {"channel": 0, "node": "Ana", "text": "First, by hand", "at_ms": 8910})
wb.call("companion.send", {"channel": 0, "node": "Ana", "text": "Second, by hand", "at_ms": 19740})
wb.sim.run(timedelta(milliseconds=29590))
```

`at_ms` is the moment in the run each message was sent. A message goes at that
moment whatever speed the run is at. Refused commands are left out.

**Only experiments** copies just the experiments, sweeps and runs.

## 4. Run it

```
python again.py
```

It opens the network again, so it starts from the saved file and not from what is
in the window. Save anything worth keeping first.

![The same run, made by the script](images/tut-clicks-same.png)

The run ends at the same millisecond with the same events. A network with an
emulated board in it comes close, but not to the same instant every time.

## 5. Change it

It is an ordinary script. Put it in a loop to try ten antenna heights, or change
`attach()` to `headless()` to run it with no window.

A row whose details were too long to keep, such as an imported file, is written
as a comment to fill in.

## Next

- [Drive it from a script](tutorial-script.html) starts from an empty file.
- [Compare settings side by side](tutorial-experiments.html) is the quicker way to try the same
  traffic under several settings.

From a script: `session.journal` returns the same history.

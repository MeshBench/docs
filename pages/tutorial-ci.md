# Test your mesh on every change

Say what has to stay true of a network, keep the network beside your code, and
have a pipeline run it on real firmware each time something changes. No window
is needed, and nobody has to remember to look.

**You need** a network, and a project on GitHub. Any other pipeline runs the same
command. It takes about ten minutes.

## 1. Say what happens

Choose **Run**, then **Schedule and checks**. Under **Happens**, pick who does
something, what, and when, and press **Add**. Here Ana says something on Public
at 5 seconds, and again every minute.

## 2. Say what has to be true

Under **Passes if**, pick a condition and press **Add**. Here Cai has to hear at
least 2 packets.

![Ana speaks every minute, and Cai has to hear two packets](images/tut-ci-checks.png)

Press **Play**, let it run for three minutes, and press **Check**. Set the number
a little under what the network manages, so that the check fails when something
has gone wrong and not when one packet is unlucky.

A network with no checks in it cannot fail.

## 3. Save it with your project

Choose **File**, then **Save a copy…**, and save it as `mesh.json` in your
project's folder. The schedule and the checks are in the file.

## 4. Run it with no window

In a terminal, in that folder:

```
meshbench test -fixture mesh.json -for 180000
```

`-for` is how long to run, in thousandths of a second of the network's own time.
Three minutes takes a few seconds. The end of the output says which checks held:

```
     5.0 s  Ana: public Hello from Ana
    65.0 s  Ana: public Hello from Ana
   125.0 s  Ana: public Hello from Ana
ok    Cai hears at least 2 packets
        2, wanted at least 2
PASS: 1 assertion, 4s
```

The command ends with 0 when every check held and 1 when one did not, which is
what a pipeline goes by.

## 5. Ask for it on every change

Save this as `.github/workflows/mesh.yml`:

```yaml
name: Mesh test
on: [push, pull_request]

jobs:
  mesh:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install MeshBench
        env:
          GH_TOKEN: ${{ github.token }}
        run: |
          gh release download -R MeshBench/meshbench -p 'meshbench_*_amd64.deb'
          sudo apt-get update
          sudo apt-get install -y ./meshbench_*_amd64.deb
      - name: Run the mesh
        run: meshbench test -fixture mesh.json -for 180000 -junit report.xml
```

The first run downloads the firmware and the ground heights the network needs.
`report.xml` is a JUnit report with one case for each check, which most pipelines
can show.

## 6. Break it

Take a repeater out of the network, save a copy over `mesh.json`, and run it
again:

![Without the repeater in the middle, Cai hears one packet and the test fails](images/tut-ci-red.png)

The check that failed is named, with what it got and what it wanted.

## If it goes wrong

| It says | Do this |
|---|---|
| *NOTHING CHECKED: the network has no checks in it* | add a condition under **Passes if**, and save the copy again |
| *there is no network file at "mesh.json"* | run it from the folder the file is in, or give the whole path |
| It passes here and fails there | look for an emulated board in the network: its timing follows the computer it runs on. Native firmware gives the same answer everywhere |

## Next

- [Tests, without a window](testing.html) covers tests written in Go and Python.
- [Drive it from a script](tutorial-script.html) is for checks this panel does not have.

From a script: `schedule.add`, `assert.add`, `assert.check`, `project.copy`.

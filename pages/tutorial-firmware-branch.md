# Test a firmware branch

Build a branch or a pull request, and compare it with a release before it goes
on a radio.

**You need** a network that is open, and an internet connection. It takes about
five minutes, most of it the first build. No compiler has to be installed:
MeshBench downloads the tools it builds with, and says how large they are first.

## 1. Open the firmware library

Choose **Network**, then **Firmware library**.

## 2. Name the branch

Press **Add your own** and choose **Branch or pull request**.

![Build a branch or pull request, with dev typed in](images/tut-branch-form.png)

- **Repository** is `owner/name` on GitHub, a URL, or a folder on this computer.
- **Branch** is a branch name, or a pull request written `#123`.
- **Build the companion too** is for a change that affects companions.

## 3. Fetch and build

Press **Fetch and build**. The build appears under **Your own builds**, named
after the branch.

![The dev build in the library, below the releases](images/tut-branch-library.png)

A build that fails shows the last lines of its output, and **Copy full log**
copies the rest.

## 4. Compare it with a release

Choose **Guided**, then **Is my firmware change better?** Pick the release as
**Build A** and the branch as **Build B**. Build B is measured against Build A.

![Picking the two builds](images/tut-branch-pick.png)

Press **Next**, then **Run both**. Both builds run on the same network with the
same message, three times each with different random numbers.

## 5. Read the verdict

![No difference worth reporting](images/tut-branch-verdict.png)

| verdict | what it means |
|---|---|
| *No difference. Every arm produced the same numbers.* | the change does nothing here |
| *No difference worth reporting* | the builds differ by no more than one build differs from itself |
| *… more than the seeds do on their own* | every run of one build came out past every run of the other |

One message on a quiet network does not exercise every change. A change to how
a busy mesh behaves needs more senders: **Open the full results** leads to the
full experiment, and [Running an experiment](experiments.html) covers it.

## Next

To run the branch on the open network, press **Use on…** beside it in the
library. This is a build for this computer, and it is not a file to flash.
Testing the image for a board needs that board's own build: see
[Firmware development](firmware-development.html).

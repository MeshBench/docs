# Release channels

MeshBench is published on two channels. A build follows its own channel
unless you tell it otherwise, so a fresh install of either kind does the right
thing before you have found the setting.

| | stable | development |
|---|---|---|
| the tag it comes from | `v0.5.0` | `v3.0.0-alpha.1`, or `v0.0.11-dev.3` |
| what it is | a commit the release pass has been walked on | whatever `main` was when it was cut |
| where it is published | the release page, the apt repository, the Homebrew tap | the release page only, marked pre-release |
| who is offered it | every stable build | builds on the development channel |

The version in the status bar says which you are running. A development build
reads `v0.0.11-dev.1 · development build`; a stable one reads its tag alone.
That word is there because a screenshot of a development build looks exactly
like a release, and a screenshot is what reaches an issue.

![The right end of the status bar on a development build](images/development-build-status.png)

## The MeshBench 3 alphas

MeshBench 3 is on the development channel as `3.0.0-alpha.1` and the alphas
that follow it. The number after `alpha` counts up, and the last alpha is
followed by `3.0.0`.

- It installs over MeshBench 2, whose releases are numbered 0.5 and below, and
  uses the same settings, terrain and firmware.
- An alpha is offered the next alpha, and then the stable release.
- MeshBench 2 on the stable channel is not offered an alpha. It is offered
  MeshBench 3 when `3.0.0` is released.
- To go back, remove MeshBench 3 and install MeshBench 2 again. A network saved
  by MeshBench 3 may be refused by MeshBench 2, so keep a copy.

The version is under **Help**, **Updates…**: *This is MeshBench
3.0.0-alpha.1.*

## Choosing a channel

In the window, choose **Help**, **Updates…**. **Stable** and **Alphas**
are the two channels, and the one in use is pressed. The rest of this section
does the same from a script.


The channel is a setting of this machine, remembered in the settings file.

1. Open a session - any session; the setting is not part of the scenario.
2. Over the control socket, ask for the channel in force:

   ```
   update.channel
   -> {"channel": "stable", "build": "stable"}
   ```

   `channel` is what the next check asks for. `build` is the channel this
   binary was cut on. They differ only when somebody has switched.
3. To follow development builds:

   ```
   update.channel {"channel": "development"}
   ```

   The status line says *release channel: development, here and on the next
   launch*. `update.check` from then on looks for the newest development
   build, and `update.download` fetches the one it found.
4. To go back, set `stable`. A development build already newer than the
   newest stable is not offered anything until a stable release passes it.

It refuses any name other than the two: *no channel called "beta": there is
stable and development*. A stored value the checker did not recognise would
fall back to a default in silence, and this setting is one where silence
costs a wrong build.

## What each channel asks

The stable channel asks the release page's own redirect - `/releases/latest`
- which costs no API call and never names a pre-release. That is not a rule
this application enforces; it is how GitHub answers, and it is what keeps a
development build off every stable install for free.

The development channel asks the release list instead, one API call, and
takes the newest release *by version* whether or not it is a pre-release. So
a development build is offered the next development build, and it is offered
the stable release that closes its series too: `0.0.11` outranks every
`0.0.11-dev.N`, because it is what they were on the way to.

Between two builds, newer means what semver means. The version number first;
then a release outranks every pre-release of the same number; then the
pre-release identifiers left to right, with numbers compared as numbers, so
`dev.10` follows `dev.9`.

## A development build is a release

A client and the workbench it drives must be the same release, and a
development build counts as one. A stable `0.0.11` client pointed at a
`0.0.11-dev.3` workbench is refused with the same message any mismatched pair
gets:

> this client is from MeshBench 0.0.11 and this workbench is MeshBench
> 0.0.11-dev.3. A client and the workbench it drives must be the same release

Install the matching client, or run the matching workbench. A working copy -
a build with no tag stamped into it - is the one thing that pairs with
anything, because there is no second version for it to disagree with.

## Cutting one

A development build is cut from `main` with one press: the **dev cut**
workflow in the repository's Actions tab. It tags the next
`vX.Y.Z-dev.N`, where N counts from the last tag of either kind, and the
ordinary release build then publishes it as a pre-release. Leave the version
input empty and it works out the series: after `v0.0.11-dev.3` the next cut is
`-dev.4`; after `v0.0.11` ships, the next is `v0.0.12-dev.1`. It refuses to cut
a pre-release of a version that already exists, because that build would sort
below the release it claims to precede.

A stable release stays a deliberate act: a `vX.Y.Z` tag pushed by hand, on a
commit the [release pass](quality-gates.html) has been walked on - ideally the
same commit as the last development build that passed it.

## Scripting a development build

A development build has development clients, published beside it as
pre-releases, which the package indexes hand out only when asked for. The
Python client is spelled the way PyPI spells a pre-release, and pip needs the
exact pin or `--pre`; the Node client keeps the tag's spelling under the `dev`
dist-tag, so a plain `npm install @meshbench/client` keeps resolving to the
stable release. An alpha is `3.0.0a1` on PyPI, and is under the `alpha`
dist-tag on npm.

```
pip install meshbench==0.0.11.dev1
npm install @meshbench/client@0.0.11-dev.1
go get github.com/MeshBench/meshbench/pkg/client-go/meshbench@v0.0.11-dev.1
```

Go takes the tag as it is up to version 1. It does not accept a version 3 tag
for this module, so ask for a MeshBench 3 alpha by the commit its tag is on:

```
pip install meshbench==3.0.0a1
npm install @meshbench/client@alpha
go get github.com/MeshBench/meshbench/pkg/client-go/meshbench@COMMIT
```

A stable client meeting a development workbench is refused at connect, as any
mismatched pair is: a client and the workbench it drives are the same release,
and the refusal names both and says the client it wants is a pre-release that
has to be asked for.

## What development builds do not get

- The apt repository and the Homebrew tap carry stable only. A development
  build is installed from the release page, as the tarball, AppImage, dmg or
  zip.
- A changelog entry of their own. The changelog describes stable releases;
  what a development build contains is everything under **Unreleased** at the
  top of it, and its release notes link there. A stable release closes that
  section under its own number.

# RF simulation: the two models

Everything about a run that involves the air passes through one layer, and that
layer can decide reception two different ways. Which one is active changes what
a result means, so it is stamped into every saved run.

A concrete case: two repeaters relay the same flood within a millisecond of
each other, and a third node hears both at similar strength. Calculated mode
sums each transmission into the other's noise and both fail. A real SX1262
usually recovers the stronger one, and waveform mode shows that, because the
chirps are synthesised, summed, and handed to a real demodulator that locks
onto the stronger frame. When "did it collide" is the question, the mode is
part of the answer.

<figure>
<svg viewBox="0 0 760 400" role="img" aria-label="Calculated and waveform reception compared">
  <defs>
    <linearGradient id="cg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="var(--accent)" stop-opacity=".22"/>
      <stop offset="1" stop-color="var(--accent)" stop-opacity=".04"/>
    </linearGradient>
    <linearGradient id="wg" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="var(--good)" stop-opacity=".22"/>
      <stop offset="1" stop-color="var(--good)" stop-opacity=".04"/>
    </linearGradient>
  </defs>

  <rect x="40" y="16" width="680" height="58" rx="8" fill="var(--sunk)" stroke="var(--rule)"/>
  <text x="380" y="40" font-size="12.5" font-weight="600" fill="var(--ink)" text-anchor="middle">Shared by both: transmit power, antenna gain in the true direction,</text>
  <text x="380" y="60" font-size="12.5" font-weight="600" fill="var(--ink)" text-anchor="middle">free space + terrain diffraction + buildings, the receiver's noise floor</text>

  <path d="M240 74 L 200 104" stroke="var(--rule)" stroke-width="2" fill="none"/>
  <path d="M520 74 L 560 104" stroke="var(--rule)" stroke-width="2" fill="none"/>
  <text x="380" y="96" font-size="11" fill="var(--faint)" text-anchor="middle">then the verdict is reached two ways</text>

  <text x="180" y="126" font-size="13" font-weight="600" fill="var(--ink)" text-anchor="middle">Calculated</text>
  <text x="180" y="144" font-size="11.5" fill="var(--dim)" text-anchor="middle">the default</text>
  <rect x="40" y="156" width="280" height="196" rx="10" fill="url(#cg)" stroke="var(--accent)" stroke-opacity=".5"/>
  <rect x="62" y="176" width="236" height="38" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="180" y="200" font-size="12" fill="var(--ink)" text-anchor="middle">signal, in dBm</text>
  <rect x="62" y="222" width="236" height="38" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="180" y="246" font-size="12" fill="var(--ink)" text-anchor="middle">overlaps weighed in dBm</text>
  <rect x="62" y="268" width="236" height="42" rx="6" fill="var(--card)" stroke="var(--accent)" stroke-dasharray="4 3"/>
  <text x="180" y="288" font-size="12" fill="var(--ink)" text-anchor="middle">SNR vs a measured curve</text>
  <text x="180" y="304" font-size="10.5" fill="var(--dim)" text-anchor="middle">fewer packets decode as it weakens</text>
  <text x="180" y="334" font-size="11.5" font-weight="600" fill="var(--ink)" text-anchor="middle">capture is a rule: 1 dB stronger wins</text>

  <text x="580" y="126" font-size="13" font-weight="600" fill="var(--ink)" text-anchor="middle">Waveform</text>
  <text x="580" y="144" font-size="11.5" fill="var(--dim)" text-anchor="middle">20 to 50 times the cost</text>
  <rect x="440" y="156" width="280" height="196" rx="10" fill="url(#wg)" stroke="var(--good)" stroke-opacity=".5"/>
  <rect x="462" y="176" width="236" height="38" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="580" y="200" font-size="12" fill="var(--ink)" text-anchor="middle">IQ samples, chirp by chirp</text>
  <rect x="462" y="222" width="236" height="38" rx="6" fill="var(--card)" stroke="var(--rule)"/>
  <text x="580" y="246" font-size="12" fill="var(--ink)" text-anchor="middle">overlaps summed coherently</text>
  <rect x="462" y="268" width="236" height="42" rx="6" fill="var(--card)" stroke="var(--good)" stroke-dasharray="4 3"/>
  <text x="580" y="288" font-size="12" fill="var(--ink)" text-anchor="middle">the real receive chain</text>
  <text x="580" y="304" font-size="10.5" fill="var(--dim)" text-anchor="middle">preamble, header, FEC, CRC</text>
  <text x="580" y="334" font-size="11.5" font-weight="600" fill="var(--ink)" text-anchor="middle">capture emerges, it is not a rule</text>

  <text x="380" y="378" font-size="11.5" fill="var(--dim)" text-anchor="middle">The channel never decides anything in either mode. It produces a signal; what reads it differs.</text>
</svg>
<figcaption>Both modes price the same path. They differ only in what happens
at the receiver: arithmetic against a curve, or a demodulator given samples.</figcaption>
</figure>

## Which to use

**Calculated** is the default and the right choice for anything large - a
national network, a coverage raster, a sweep across seeds. It is the mode most
questions should be asked in.

**Waveform** answers what arithmetic cannot: whether two overlapping
transmissions capture or collide, what a partial overlap actually costs, and
what a receiver would hear if an SDR were attached to it.

| | Calculated | Waveform |
|---|---|---|
| verdict from | link-budget SNR | a decoded frame |
| concurrent transmissions | weighed against each other, in dBm | summed coherently, as samples |
| capture effect | a rule: 1 dB stronger survives | emerges from the physics |
| partial overlap | counted in symbols lost | costs what it actually costs |
| cost, 300-node burst | 46 ms | 1.0 to 2.3 s |

## How close the two are

Calculated mode's rules are measured from waveform mode and from published
measurements of real radios, and tests hold the two together:

- **Weak links.** At the published limit of a spreading factor, 1 packet in 100
  is lost. Weaker than that, both modes lose the same share, and CR 4/7 and 4/8
  reach a little further than 4/5 and 4/6.
- **Collisions.** A packet survives another when it is 1 dB stronger. With five
  nodes of thirty sending at almost the same moment, over twelve layouts,
  waveform mode delivers 192 packets and calculated mode 196.

They still disagree about individual packets, mostly where a collision only
partly overlaps. Compare two runs in the same mode. The mode is stamped into
every saved run for that reason.

The effects under **Settings › Simulation › Realism** are off by default. An
echo, fading and receiver loss work in both modes. Crystal error is only in
waveform mode, where the receiver corrects it as a real one does. Clipping is
only in waveform mode.

## Several networks at once

Networks can share a map, and each affects the others as it would on the air:

| The other network | What happens |
|---|---|
| Same settings, another sync word | Fills the channel and collides. Neither receives the other's packets |
| Another spreading factor on the channel | Adds noise. It has to be about 14 to 19 dB louder to stop a weak link |
| A channel that overlaps | The part inside the receiver's channel adds noise |
| A channel beside it | Only a much louder signal gets past the receiver's filters |

UK Meshtastic on 869.525 MHz covers all of MeshCore's 869.618 MHz channel, for
example, so a nearby Meshtastic node can drown out a distant MeshCore one.

The sync word comes from each node's own radio, so there is nothing to set. The
waterfall shows whatever lands in the node's channel, on any network's settings.

## Switching

**Settings › Simulation › Reception physics**: **Fast** is calculated, **Full
chain** is waveform. The verb is `rf.mode`. It applies on a
whole-transmission boundary, so a run can be switched while it plays without
cutting a frame in half. The bar at the top of the window names the active
mode, and pressing it there switches too.

## Where to go next

- [The RF chain](rf-chain.html) - the physics both modes share: path loss,
  terrain, summation, noise.
- [The waveform](waveform.html) - the sample-accurate path in full, including
  the SDR observer and the carrier-sense detector.
- [What it does not do](what-it-does-not-do.html) - the error budget for each
  mode.

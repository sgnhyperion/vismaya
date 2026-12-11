# Vismaya, 27,000 pieces of trouble

A portrait that doesn't sit still. She's built from ~27,000 points of light,
each one holding a position it was given — and willing to leave it if you push.

Her photo is sampled at full resolution and points are scattered by *importance*:
warmth separates her from the background (skin and the cream dress are warm, the
building and foliage behind her are not), and a wide-stencil edge pass makes sure
her eyes, lashes and smile survive the downsample instead of melting into smooth
skin. Dark hair gets a cool rim colour so her silhouette reads rather than
vanishing into the dark.

Each point is pulled toward its home by a spring, pushed around by a diffusing
velocity field the cursor stirs, and carried by a slow curl of air. Disturb her
however you like — she reassembles.

She stands in a nebula: two drifting cloud sheets, a few hundred twinkling stars
(the bright ones get diffraction spikes), free stardust motes riding the same
stirred air she does, and the occasional shooting star. Her own points pick up
the colour of the place — an aurora drifts across her in soft diagonal bands,
shifting hue while preserving each point's brightness, so her face keeps its
modelling instead of turning into a rainbow.

## Run

    ./start.sh            # serves on 8765 and opens the browser

Or: `python3 -m http.server 8765` then open http://localhost:8765/

## What to do

| | |
|---|---|
| move the cursor | the points part and swirl around you; her smile glows through where you linger |
| click / tap | **supernova** — a flash, then a shock front travels outward and blows her apart only as it reaches each point, so she comes apart in a ring. Fast points burn blue-white and cool back to their own colour as they slow |
| `D` / ORBIT | she gives in to a spiral — the home spring loosens, angular momentum takes over, and the trails stretch into comet tails |
| `P` / FOCUS | the spring stiffens and the photograph materialises underneath as the points lock onto their exact pixels |
| `C` / HER COLOURS | her real colours wash outward from her face with a glowing front, masked to the points themselves |
| `SPACE` / SUPERNOVA | detonate from the centre |
| KEEP THIS | save the current frame as a PNG |

`index.html?auto` skips the intro and starts her already assembled.

Frame rate is top-right. If it drops below ~44fps the field thins itself rather
than stuttering.

## Files

- `index.html` — everything (markup, styles, simulation, render loop)
- `portrait.jpg` — the source photo

Earlier versions are in the session scratchpad: a green Matrix one, a cosmic
aurora one, and a dark-room one where you carry a lamp and her face is relit
per-pixel on the GPU.

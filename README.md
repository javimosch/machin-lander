 machin-lander# machin-lander
 machin-lander
 machin-lander**A thrust-vectoring lunar lander that *learned* to land — trained by [tinybrain](https://github.com/javimosch/tinybrain) neuroevolution in pure [machin](https://github.com/javimosch/machin) (MFL).** A tiny neural network (7 sensors → 10 → 2, one small JSON artifact) flies a 2D lander down through a rigorous analytic physics sim and sets it on the pad — soft, upright, with fuel to spare.
 machin-lander
 machin-landerSecond entry in the "tinybrain learns to \_\_\_" demo family, after the [racing car](https://github.com/javimosch/tinybrain).
 machin-lander
 machin-lander## M0 — headless core
 machin-lander
 machin-lander- **Analytic rigid-body physics** (`src/lander.src`): position, velocity, tilt, angular velocity, fuel; gravity, a torque-limited gimballed main engine, RCS-like angular damping, a landing pad, out-of-bounds loss. Pure MFL, deterministic, thousands of episodes/second. Physics is test-enforced (free-fall = g·dt; hover holds altitude; friction of the controls).
 machin-lander- **Net contract**: inputs = pad-relative x, altitude, vx, vy, tilt, angular velocity, fuel (all normalized); outputs = main throttle + rotation control.
 machin-lander- **Dense shaped fitness** (no cliffs): rewards proximity + gentleness + uprightness at the end, a smooth soft-landing bonus, and fuel efficiency once down. Robust = worst of 3 fresh spawns.
 machin-lander- **Result**: evolution learns to land in seconds. The shipped artifact (`ml/models/lander.json`, trained by tinybrain's ES trainer) **soft-lands 100/100 unseen seeds with ~44% fuel left.**
 machin-lander
 machin-lander```sh
 machin-landermachin test src/lander.src ml/vendor/tinybrain.src ml/vendor/evolve.src tests/lander_test.src   # 13 assertions
 machin-landermachin encode src/lander.src ml/vendor/tinybrain.src ml/vendor/evolve.src examples/train.src > /tmp/lt.mfl && machin run /tmp/lt.mfl
 machin-lander```
 machin-lander
 machin-lander## M1 — raylib viewer
 machin-lander
 machin-lander```sh
 machin-lander./build.sh && ./lander-game   # champion + 4 mutants descending onto the pad, exhaust plumes, HUD
 machin-lander```
 machin-lander
 machin-lander## M2 — the browser (wasm)
 machin-lander
 machin-lander**[▶ live demo](https://javimosch.github.io/machin-lander/)** — the same `src/lander.src` physics compiled `--target wasm`; a ~90-line canvas host polls per-lander state and draws. No physics or inference in JS.
 machin-lander
 machin-lander```sh
 machin-lander./web/build.sh   # -> docs/ (GitHub Pages)
 machin-lander```

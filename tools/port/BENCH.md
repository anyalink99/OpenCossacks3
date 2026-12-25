# Performance bench

`tools/port/bench.py` runs one fixed scenario on the original game and on the port and measures both in the same
way. It tracks how far the port is from the original, and catches the commits that make the port faster or slower.

## The scenario

| Step | What is measured |
|---|---|
| Start | seconds from the start of the exe to the main menu |
| Main menu | frames per second, memory |
| Editor | seconds from the main menu to the editor; frames per second of the empty map |
| 1000 hussars | 1000 Polish winged hussars packed close together, so they push each other; frames per second |
| 5000 hussars | 4000 more in the same place; frames per second |
| Editor to the main menu | seconds, with the 5000 hussars on the map |
| 1000 houses | the editor again, 1000 Polish houses side by side; frames per second |
| Editor to the main menu | seconds, with the 1000 houses on the map |
| Single player game | 3 computer players, the smallest map, Thousands, 15 minutes of peace, a fixed map key: seconds from the start button until the game runs; frames per second; memory |

The same conditions in every run:

- the drawing area is 1280x768, in a visible window;
- the highest graphics of the game's settings menu, no sound;
- fixed camera views, and every unit and house fits inside the view;
- a profile of its own (`Documents/oc3bench`), so the user's settings are not touched.

The step sizes, the cameras and the settings live in `bench.py` (`HUSSAR_STEP`, `CAMERAS`, `SETTINGS`).
Nothing of the harness is inside the exe: the game runs `bot.script` from its own data, so the original is
measured as it is.

## When to run it

- On demand.
- When many port commits have piled up since the last series (about 15).
- After changes that may touch performance:
  - the render loop, the scene viewer, the window or OpenGL;
  - drawing of units, buildings and terrain;
  - path search, collisions and the unit update;
  - memory management;
  - the build options (`build.py`, the compiler switches).
- Before a release.

One run takes about 3 minutes. A series is 4 runs of one build; compare the means, not single runs. Never run two
games at once.

## How to run it and record a series

```
python tools/port/build.py --program OpenCossacks3.lpr --target win32
python tools/port/bench.py run --exe port --label port-release --visible      # 4 times
python tools/port/bench.py mean <the 4 result files> --out mean.json
python tools/port/bench.py mean --md <the 4 result files>                       # the table of the series
python tools/port/bench.py compare tools/port/bench-baseline/original-mean.json <mean.json> ... --names A,B,...
```

The results go to `.local/port/bench/`. Copy the result files of a series to
`tools/port/bench-results/<date>-<label>/run1..4.json` with `mean.json` and `mean.txt`.
Then add a row to the history below and refresh the comparison.

## Current performance

The original (mean of 4 runs) against the port of 2026-12-25 (mean of 2 runs). The difference is from the original:
🟢 better by 5% or more, 🔴 worse by 5% or more, no mark within 5%.

| | Original (4 runs) | Port release (2 runs) |
|---|---:|---:|
| Start to the main menu, s | 8.88 | 13.78 (+55%) 🔴 |
| Main menu, fps | 819 | 652 (-20%) 🔴 |
| Main menu to the editor, s | 0.08 | 0.15 (+88%) 🔴 |
| Empty editor, fps | 1063 | 872 (-18%) 🔴 |
| 1000 hussars, fps | 136 | 104 (-24%) 🔴 |
| 5000 hussars, fps | 28.7 | 19.1 (-33%) 🔴 |
| Editor to the main menu (5000 hussars), s | 0.52 | 0.86 (+67%) 🔴 |
| 1000 houses, fps | 140 | 104 (-25%) 🔴 |
| Editor to the main menu (1000 houses), s | 0.49 | 0.82 (+69%) 🔴 |
| Start button to a running game, s | 13.63 | 16.37 (+20%) 🔴 |
| Single player game, fps | 427 | 320 (-25%) 🔴 |
| Main menu, private memory, MB | 657 | 803 (+22%) 🔴 |
| Single player game, working set, MB | 723 | 761 (+5%) 🔴 |
| Single player game, private memory, MB | 947 | 988 (+4%) |

**What stands out:**

- Packed units and houses reach two thirds to three quarters of the original's frame rate: 5000 hussars 67%, 1000
  hussars 76%, 1000 houses 75%.
- Leaving the editor with many objects on the map takes 1.7 times as long.
- The start of a single player game took 23.6 s in the series before and takes 16.4 s now. With both programs on the
  hidden desktop the port is faster than the original there (`PERFORMANCE.md`).
- 5000 hussars had 20.7 frames per second in the series before and have 19.1 now, the empty editor 915 and 872. The two
  runs with the hussars are 8% apart, so this is not proven to be slower code.
- `PERFORMANCE.md` says where the time goes.

**Known effects on the numbers:**

- The port ran on the hidden desktop, the original in a visible window. The frame rates differ by up to 10% between the
  two, and the two starts take 4 to 5 s longer on the hidden desktop.
- The port's runs had the frame counter (`Diagnostics.ShowFPS`) on; the original has none. It costs about
  0.05 ms a frame: about 4% at 500 frames per second and more, within the spread at 100 and below.
- Destroying thousands of objects in the editor makes the original show "Context deactivation failed", so the
  scenario destroys nothing.

## History

| Date | Build | Runs | Start, s | Menu, fps | 1000 hussars, fps | 5000 hussars, fps | 1000 houses, fps | Game start, s | Game, fps | Files |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 2026-12-22 | original | 4 | 8.88 | 819 | 136 | 28.7 | 140 | 13.63 | 427 | [bench-baseline](bench-baseline/) |
| 2026-12-22 | port release, 47716249e | 4 | 16.24 | 602 | 86.2 | 11.8 | 45.6 | 38.12 | 305 | [2026-12-22-port-release](bench-results/2026-12-22-port-release/) |
| 2026-12-22 | port debug, 47716249e | 4 | 16.18 | 593 | 86.7 | 12.6 | 51.7 | 35.41 | 301 | [2026-12-22-port-debug](bench-results/2026-12-22-port-debug/) |
| 2026-12-23 | port release, hidden desktop | 3 | 15.68 | 637 | 105 | 20.7 | 106 | 23.55 | 326 | [2026-12-23-port-trace-hooks](bench-results/2026-12-23-port-trace-hooks/) |
| 2026-12-25 | port release, hidden desktop | 2 | 13.78 | 652 | 104 | 19.1 | 104 | 16.37 | 320 | [2026-12-25-port-release](bench-results/2026-12-25-port-release/) |

## The runs of each series

The spread is (max - min) / mean.

<details><summary>2026-12-22, original</summary>

| | run 1 | run 2 | run 3 | run 4 | mean | spread |
|---|---:|---:|---:|---:|---:|---:|
| Start to the main menu, s | 8.46 | 8.17 | 9.24 | 9.63 | **8.88** | 17% |
| Main menu, fps | 834 | 800 | 832 | 812 | **819** | 4% |
| Main menu to the editor, s | 0.08 | 0.08 | 0.08 | 0.08 | **0.08** | 6% |
| Empty editor, fps | 1071 | 1073 | 1045 | 1063 | **1063** | 3% |
| 1000 hussars, fps | 139 | 135 | 134 | 136 | **136** | 3% |
| 5000 hussars, fps | 27.8 | 28.1 | 29.6 | 29.2 | **28.7** | 7% |
| Editor to the main menu (5000 hussars), s | 0.51 | 0.51 | 0.51 | 0.53 | **0.52** | 5% |
| 1000 houses, fps | 142 | 139 | 140 | 139 | **140** | 2% |
| Editor to the main menu (1000 houses), s | 0.46 | 0.47 | 0.52 | 0.50 | **0.49** | 11% |
| Start button to a running game, s | 13.51 | 13.77 | 13.63 | 13.62 | **13.63** | 2% |
| Single player game, fps | 450 | 426 | 411 | 420 | **427** | 9% |
| Main menu, private memory, MB | 668 | 653 | 653 | 653 | **657** | 2% |
| Single player game, working set, MB | 734 | 730 | 712 | 714 | **723** | 3% |
| Single player game, private memory, MB | 969 | 950 | 935 | 936 | **947** | 4% |

</details>

<details><summary>2026-12-22, port release, 47716249e</summary>

| | run 1 | run 2 | run 3 | run 4 | mean | spread |
|---|---:|---:|---:|---:|---:|---:|
| Start to the main menu, s | 16.78 | 15.04 | 16.59 | 16.55 | **16.24** | 11% |
| Main menu, fps | 622 | 565 | 608 | 612 | **602** | 9% |
| Main menu to the editor, s | 0.17 | 0.18 | 0.16 | 0.17 | **0.17** | 9% |
| Empty editor, fps | 784 | 801 | 811 | 806 | **800** | 3% |
| 1000 hussars, fps | 85.0 | 85.3 | 86.2 | 88.3 | **86.2** | 4% |
| 5000 hussars, fps | 11.7 | 11.5 | 12.0 | 12.0 | **11.8** | 4% |
| Editor to the main menu (5000 hussars), s | 3.33 | 3.28 | 3.30 | 3.29 | **3.30** | 1% |
| 1000 houses, fps | 45.1 | 44.9 | 44.4 | 47.9 | **45.6** | 8% |
| Editor to the main menu (1000 houses), s | 2.73 | 2.83 | 2.73 | 2.72 | **2.75** | 4% |
| Start button to a running game, s | 37.71 | 38.59 | 38.11 | 38.07 | **38.12** | 2% |
| Single player game, fps | 300 | 303 | 311 | 308 | **305** | 4% |
| Main menu, private memory, MB | 688 | 683 | 673 | 672 | **679** | 2% |
| Single player game, working set, MB | 778 | 755 | 754 | 756 | **761** | 3% |
| Single player game, private memory, MB | 960 | 927 | 926 | 928 | **935** | 4% |

</details>

<details><summary>2026-12-22, port debug, 47716249e</summary>

| | run 1 | run 2 | run 3 | run 4 | mean | spread |
|---|---:|---:|---:|---:|---:|---:|
| Start to the main menu, s | 16.73 | 15.99 | 15.97 | 16.04 | **16.18** | 5% |
| Main menu, fps | 606 | 605 | 555 | 607 | **593** | 9% |
| Main menu to the editor, s | 0.16 | 0.16 | 0.17 | 0.16 | **0.16** | 8% |
| Empty editor, fps | 805 | 805 | 813 | 799 | **805** | 2% |
| 1000 hussars, fps | 84.9 | 85.7 | 88.2 | 88.0 | **86.7** | 4% |
| 5000 hussars, fps | 12.3 | 12.8 | 12.9 | 12.3 | **12.6** | 5% |
| Editor to the main menu (5000 hussars), s | 2.90 | 2.88 | 2.89 | 2.85 | **2.88** | 2% |
| 1000 houses, fps | 52.2 | 52.0 | 51.0 | 51.6 | **51.7** | 2% |
| Editor to the main menu (1000 houses), s | 2.42 | 2.46 | 2.48 | 2.49 | **2.46** | 3% |
| Start button to a running game, s | 35.77 | 35.52 | 35.15 | 35.20 | **35.41** | 2% |
| Single player game, fps | 296 | 296 | 309 | 303 | **301** | 4% |
| Main menu, private memory, MB | 669 | 668 | 669 | 669 | **669** | 0% |
| Single player game, working set, MB | 763 | 764 | 762 | 762 | **763** | 0% |
| Single player game, private memory, MB | 936 | 937 | 936 | 936 | **936** | 0% |

</details>

<details><summary>2026-12-23, port release, hidden desktop</summary>

| | run 1 | run 2 | run 3 | mean | spread |
|---|---:|---:|---:|---:|---:|
| Start to the main menu, s | 15.68 | 15.41 | 15.94 | **15.68** | 3% |
| Main menu, fps | 690 | 637 | 585 | **637** | 17% |
| Main menu to the editor, s | 0.17 | 0.23 | 0.23 | **0.21** | 29% |
| Empty editor, fps | 909 | 921 | 915 | **915** | 1% |
| 1000 hussars, fps | 105 | 106 | 105 | **105** | 1% |
| 5000 hussars, fps | 20.7 | 20.7 | 20.6 | **20.7** | 0% |
| Editor to the main menu (5000 hussars), s | 0.76 | 0.71 | 0.80 | **0.76** | 12% |
| 1000 houses, fps | 106 | 106 | 105 | **106** | 1% |
| Editor to the main menu (1000 houses), s | 0.85 | 0.87 | 0.84 | **0.85** | 4% |
| Start button to a running game, s | 23.27 | 23.71 | 23.68 | **23.55** | 2% |
| Single player game, fps | 327 | 311 | 339 | **326** | 9% |
| Main menu, private memory, MB | 774 | 775 | 775 | **775** | 0% |
| Single player game, working set, MB | 759 | 759 | 759 | **759** | 0% |
| Single player game, private memory, MB | 985 | 986 | 985 | **985** | 0% |

</details>

<details><summary>2026-12-25, port release, hidden desktop</summary>

| | run 1 | run 2 | mean | spread |
|---|---:|---:|---:|---:|
| Start to the main menu, s | 14.28 | 13.29 | **13.78** | 7% |
| Main menu, fps | 628 | 675 | **652** | 7% |
| Main menu to the editor, s | 0.15 | 0.15 | **0.15** | 0% |
| Empty editor, fps | 855 | 889 | **872** | 4% |
| 1000 hussars, fps | 103 | 105 | **104** | 2% |
| 5000 hussars, fps | 19.8 | 18.4 | **19.1** | 8% |
| Editor to the main menu (5000 hussars), s | 0.89 | 0.83 | **0.86** | 6% |
| 1000 houses, fps | 105 | 104 | **104** | 1% |
| Editor to the main menu (1000 houses), s | 0.73 | 0.91 | **0.82** | 23% |
| Start button to a running game, s | 16.42 | 16.32 | **16.37** | 1% |
| Single player game, fps | 315 | 325 | **320** | 3% |
| Main menu, private memory, MB | 810 | 797 | **803** | 2% |
| Single player game, working set, MB | 762 | 761 | **761** | 0% |
| Single player game, private memory, MB | 988 | 987 | **988** | 0% |

</details>

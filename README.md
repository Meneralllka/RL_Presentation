# Fast adaptation to changed dynamics: group-project slides

Slides for the Reinforcement Learning and Optimal Control group project, built on the template from the Science and Tech Day screen loop: 16:9, large light type, videos playing on the slide, with a dark and a bright theme. The audience is the professor and other NYU students, so the slides are technical and have no lab branding or contact block. All numbers come from the final version of the second preliminary report.

**Online:** https://meneralllka.github.io/RL_Presentation/ (GitHub Pages, from the `main` branch of [Meneralllka/RL_Presentation](https://github.com/Meneralllka/RL_Presentation)). It works exactly like the local copy: same keys, same theme button. Add `#9` to the address to open on slide 9.

| File | What it is |
| --- | --- |
| `slides.html` | The deck: 13 slides plus one backup slide after Q&A, each speaker's name in the bottom-right corner. |
| `index.html` | The page GitHub Pages opens first. It forwards to `slides.html`. |
| `Start slides.bat` | Double-click to open the deck full screen in Edge. Alt+F4 closes it. |
| `vid/three-boxes.mp4` | The run over the three tilted boxes (8 s), used on slides 1, 6 and 13. |
| `vid/training.mp4` | The training environment: 4,096 robots learning in parallel to jump onto a level box (12.4 s). Slide 3, above the test course. |
| `vid/pull-none.mp4` | The failure case: no adaptation under the 10 N sideways pull, dragged off the tilted box (8 s). Slides 2 and 9. |
| `vid/pull-both.mp4` | The same pull with both levels adapting: the robot lands (8 s). Slide 9, next to `pull-none`. |
| `img/course.jpg` | The course, from the report (Fig. 2). Slide 3. |
| `img/pull-*.jpg` | Fig. 1 of the report, one jump without and with adaptation. Spare stills: the clips replaced them on slide 9. |
| `previews/` | A still of each slide in the dark theme, the same in `previews/bright/`, and the overviews `all-slides.png` and `all-slides-bright.png`. |

## Presenting

1. Double-click **`Start slides.bat`**. Or open `slides.html` in Edge or Chrome and press **F** for full screen.
2. **→**, **Space**, **Page Down** or a click goes forward. **←** or **Page Up** goes back. **Home** and **End** jump to the first slide and to Q&A. A presentation clicker works too, because it sends Page Down and Page Up.
3. **T** or the button in the top-right corner switches between the dark and the bright theme. The deck remembers the choice on that computer. The button shows only while the mouse moves and hides with the pointer.
4. The mouse pointer hides after 2 seconds without movement.
5. **Slide 10 has three builds.** The chart opens dimmed. The first → grows the bars inside training, the second grows the pull bars (outside training) and dims the inside, the third brings everything up for the closing message, and the fourth goes on to slide 11. **←** takes them back one at a time.
6. After the Q&A slide, **→** once more opens the backup slide (what each level covers, with the three research questions), in case someone asks. It has no slide number, and the progress bar is already full at Q&A.

**Which theme?** On a projector in a lit room, black turns into a washed-out gray and thin light text loses contrast, so the bright theme is usually easier to read. In a darkened room the dark theme looks better and the videos (dark renders) blend into the slide. Try both on the room's projector before the talk; switching takes one key, even mid-talk.

It works offline. Keep the `vid/` and `img/` folders next to `slides.html`. `slides.html#7` opens on slide 7.

## The clips

The two `pull-*.mp4` clips come from the separate renders `side10_none.mp4` and `side10_ours.mp4` (1280×720, 8 s each). Each is cropped to 1280×640 from row 12 to cut off the caption burned in at the bottom; the slides give the names and the 10% and 90% themselves.

`training.mp4` comes from `rma_training_parallel_cmd_blender.mp4` (1920×1080, 12.4 s). It is cropped to the middle band, which leaves out the burned-in caption and most of the black sky, and scaled to 1400 wide; the slide gives the caption's text instead.

Slide 2 shows the failure on its own. Slide 9 shows the two side by side, and they play in step: the right clip follows the left one, so the jump happens at the same moment in both.

To cut them again from new renders of the same size (PowerShell, from this folder; keep crop offsets even):

```powershell
ffmpeg -i "path\to\side10_none.mp4" -vf "crop=1280:640:0:12" -c:v libx264 -crf 20 -pix_fmt yuv420p -an -movflags +faststart vid\pull-none.mp4
```

```powershell
ffmpeg -i "path\to\side10_ours.mp4" -vf "crop=1280:640:0:12" -c:v libx264 -crf 20 -pix_fmt yuv420p -an -movflags +faststart vid\pull-both.mp4
```

```powershell
ffmpeg -i "path\to\rma_training_parallel_cmd_blender.mp4" -vf "crop=1920:652:0:230,scale=1400:-2" -c:v libx264 -crf 23 -pix_fmt yuv420p -an -movflags +faststart vid\training.mp4
```

## Who presents what

| Slides | Section | Speaker |
| --- | --- | --- |
| 1–4 | Introduction: why fast adaptation, the task, existing methods | Kathy Zhuo |
| 5–7 | Method: system, planner, how each level adapts | Daniil Filimonov |
| 8–10 | Results: setup, the same pull with and without adaptation, the chart | Magan Lee |
| 11–12 | AI and society; conclusions and limitations | Wendi Liang |
| 13 | Q&A | Chung-Pang Wang |
| Backup | What each level covers: only if a question needs it | whoever answers |

The title slide lists the whole team: Chung-Pang Wang, Magan Lee, Wendi Liang, Kathy Zhuo and Daniil Filimonov. Chung-Pang doesn't present a section; he takes the questions, so the last slide shows his name. To change who presents a slide, edit its `data-who` in `slides.html`.

## Speaker notes

**1 · Title (Kathy).** "We study how a legged robot can adapt within seconds to dynamics it wasn't trained for, without retraining and without being told what changed." The video is our controller on the course.

**2 · Why fast adaptation (Kathy).** Robots are trained under nominal dynamics, then meet a slippery floor, a heavier body, a steady push, a weakened motor. Retraining on the spot isn't possible and no list of cases is complete. Goal: adapt within seconds, not told the kind of change. The video is the failure: with no adaptation, a steady 10 N sideways pull drags the robot off the tilted box. Only 10% of such runs land on all three boxes.

**3 · The task (Kathy).** Top, training: 4,096 robots learn in parallel to make one jump onto a level box (PPO, 10,000 iterations, about 1.5 h on one RTX 5080; the green arrows are the velocity commands). The policy never sees a tilted box, a second box or a pull. Bottom, the test: a simulated Unitree Go1 runs up, jumps a 0.5 m gap onto a box rolled 20° sideways, then without stopping onto a second (−20°) and a third (+20°). Each box is 2.5 m: about a metre to land on, the rest to gain speed again. A landing that leaves a foot off the box ends the run. The policy was trained to jump on a single flat platform, so whatever the robot learns about the change, it learns while it runs.

**4 · Existing methods (Kathy).** A change in dynamics is a hidden part of the state, so the problem is a POMDP. A policy that conditions on history can reveal it: RMA and LocoFormer do this for legged robots. The other place to adapt is the planner's model: Nagabandi et al. adapt a meta-learned model inside MPPI, LLA-MPPI chooses from a bank of simulators (limited to what's in the bank), Neural-Fly fits a few residual coefficients online. Prior work adapts one level or the other; we build both and ask three questions, the ones the results answer: Q1, can the planner adapt without being told what kind of change it faces? Q2, does a policy with history adapt by itself? Q3, what does each level cover, and is there a reason to have both?

**5 · System (Daniil).** Two levels. MPPI, the optimal-control level, sends run-up, steering and take-off commands to a PPO jump policy, which outputs 12 joint targets at 50 Hz. MPPI scores each sampled plan by rolling it out in a copy of the simulator driven by the same policy. Orange is how the planner adapts: a residual added to the nominal simulator, with coefficients fitted by least squares against a nominal twin. Blue is how the policy adapts: a latent estimated from half a second of history. The line at the bottom right ties it to the course: the planner is sampling-based MPC from Lecture 6 (MPPI, a zeroth-order method), the policy is trained with PPO, the actor-critic method of Lectures 11–12.

**6 · Planner (Daniil).** The list on the slide follows one re-plan in order: copy, sample, roll out, score, blend. At every re-plan the robot's full state, including the policy's memory, is copied into 256 simulators. A plan is 17 numbers: forward speed, sideways speed and turn rate at 5 knots over 2 s, plus take-off time and vertical take-off speed. The cost knows only geometry: distance to the goal, time fallen, speed left at the end. Because the rollouts run the policy itself, the only model error is in the physics of the copies. One re-plan takes 0.73 s on an RTX 5080, so it's not real-time yet.

**7 · How each level adapts (Daniil).** The headline is the whole idea: the planner corrects its simulator, the policy reads its own history. Planner: at every step the robot's state is copied into a twin with nominal physics and both take the same action. The residual is the acceleration the nominal simulator doesn't explain, modelled as Φ(x)·a with 11 coefficients, as in Neural-Fly, and solved by ridge regression over the run-up. It's never told what kind of change it faces, and it costs 18% more time per re-plan. Policy: RMA in two phases. Phase 1 trains the policy with a latent encoded from the true randomized values. Phase 2 trains 1-D convolutions to estimate that latent from the last 25 steps. Unlike the residual, this level is told in training which kinds of change exist. Neither level ever saw a tilted box.

**8 · Setup (Magan).** Four controllers: each level either adapts or not. Inside training: gravity 7 and 12, the two ends of the training range. Outside training: a sideways pull of 5, 10 or 15 N, which is in no training data and can't be expressed as gravity or friction. Success means landing on all three boxes. 128 to 160 runs per cell, so one standard error is at most 4 points.

**9 · The same pull, two controllers (Magan).** The same 10 N pull, played in step. Left, no adaptation: the pull drags the robot off the tilted box, as on slide 2 (10% land on all three boxes). Right, both levels adapting: the plan allows for the pull and the robot lands (90%). The colored lines ahead of the robot are the sampled plans.

**10 · The chart (Magan).** Three builds: the chart opens dimmed; press → to grow the bars inside training and talk through them, → again to grow the pull, outside training, while the inside dims, and → once more to bring everything up for the closing message. Read across. At nominal, every controller is around 80%. At gravity 12, the policy without history fails (40%, 48% with the residual planner). Under the 10 N pull, a fixed planner fails (10% and 31%) and the residual planner recovers it (78%, 90% with both). The last group needs both levels: 44% and 41% alone, 77% together. Close with the message: each level alone fails a different condition (the policy alone fails the pull, the planner alone fails high gravity), and with both every condition is at 75% or more. The backup slide after Q&A has this in detail if someone asks.

**11 · AI and society (Wendi).** From the report's AI and Society section. Opportunities: robots that adapt to changing conditions and worn parts could work reliably where it's dangerous for people (mines, construction sites, search and rescue), with people reviewing their actions in real time. Risks: military use or exploitation by hackers; a robot that stopped obeying its operator would be hard to stop because it adapts; and it decides in a fraction of a second, faster than a person can step in. Safeguards: emergency human intervention, a conservative fallback when the adaptation estimates grow unusually large, and logging every adaptation for review and improvement.

**12 · Conclusions (Wendi).** The planner covers changes that training didn't anticipate; the policy makes the jump itself. Limitations, in the order on the slide: only dynamic changes were tested, not kinematic ones; everything is in simulation, the residual uses the simulator's full state, and the planner is not real-time; changes can't be too extreme (at low friction on a tilted box the residual didn't help in earlier tests); the two levels are partly redundant (at gravity 7 the planner alone is at 89%, both at 83%, within two standard errors); dynamics are constant within a run, so slow drift and mid-run changes are untested.

**13 · Questions (Wendi hands over to Chung-Pang).** Wendi thanks the audience; Chung-Pang takes the questions. The slide lists next steps from the report: a real-time planner, residual features trained with slopes and low friction, changes in the middle of a run, motor faults.

**Backup · What each level covers (after Q&A, only if asked).** The three research questions, answered. Q1: under a pull nothing was trained on, the residual planner adapts, level with a planner given the true pull (86%). Q2: at high gravity the RMA policy adapts by itself, 71% against 40% without history, and no planner helps the policy without history, not even with the true gravity (38%). Q3: the levels cover different changes; with both, every condition is at 75% or more.

## Before the talk

- Slide 6's caption says "Sampled rollouts fan out ahead of the robot". Check that it matches what the colored lines in the video are.
- Try the dark and the bright theme on the room's projector (key **T**).

## Publishing

This folder is a git repository whose `origin` is https://github.com/Meneralllka/RL_Presentation, and GitHub Pages serves its `main` branch. After editing, push the change and the site updates within a minute or two (PowerShell, from this folder):

```powershell
git add -A; git commit -m "Describe the change"; git push
```

`.nojekyll` tells GitHub Pages to serve the files as they are, without running Jekyll.

## Editing

Each slide is a `<section>` in `slides.html`, in order, with its section and speaker in `data-section` and `data-who`. The chart's numbers are in the `DATA` list in the script at the bottom (Table I of the report). Colors are set once at the top, as two sets: one for the dark theme, one for the bright theme. In both, gray means neither level adapts, blue the policy, orange the planner and aqua both. They are the same on every slide. Each set was checked for color-blind readers and contrast against its own background; the bright set uses slightly deeper shades so they hold up on the light gray.

To refresh the previews after edits (PowerShell, from this folder). `?theme=light` or `?theme=dark` in the address opens the deck in that theme, and `&step=3` opens slide 10 with every bar shown (the previews use it):

```powershell
foreach ($t in "dark", "light") { foreach ($n in 1..14) { $out = if ($t -eq "dark") { "$PWD\previews\slide-$('{0:d2}' -f $n).png" } else { "$PWD\previews\bright\slide-$('{0:d2}' -f $n).png" }; & "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --headless=new --hide-scrollbars --window-size=1920,1080 --timeout=2500 --screenshot="$out" "file:///$($PWD.Path -replace '\\','/')/slides.html?still&theme=$t$(if ($n -eq 10) { '&step=3' })#$n" } }
```

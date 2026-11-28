# CLAUDE.md — Little Learners

Guidance for Claude Code working on this project.

## What this is

Little Learners is a hackathon prototype: a playful, design-led web app that helps children aged about 3–8 practise early learning — letters, letter sounds, letter tracing, and visual multiplication. Parents can see progress through a small "grown-ups" panel. Teachers may use it in class later.

The main goal is **delightful design**: attractive screens, good sound, and warm, immediate feedback that makes a child want to tap. Learning outcomes come second in a hackathon demo, but the app should still teach something real.

## Current state

- `index.html` is the whole website (one file, no build step). It is a responsive, desktop-first page styled as a school copybook.
- Sections, top to bottom: sticky nav with notebook-divider tabs; hero with a live tracing worksheet; "Pick something to practise" board (tabs: Letters, Sounds, Trace, Numbers); progress report with stickers; "For parents and teachers"; footer.
- Tracing is a factory, `makeTracer()`, used twice (hero and Trace tab). Reward feedback is a full-screen "Very good!" stamp with flying stars (`reward()`).
- Art direction: ruled paper with a red margin, four-line handwriting guides (blue top line, dashed middle, red baseline), flat crayon colours (`--red --yellow --blue --green`), 3px ink outlines (`--ink`), hard offset shadows. No gradients, blur, or glow.
- Type: Londrina Solid (display) and Andika (text, made for early readers) from Google Fonts, with system fallbacks. Needs internet on first load.
- Mascot: an original panda in SVG (`pandaSVG()`); do not swap in artwork copied from other apps. Letter pictures are emoji inside round stickers (a known weak spot; replace with drawn art if time allows).
- Daily goal: 5 stars shown as a row of stars, no penalty for missing it. No streaks.
- `home.html` is an old prototype and can be deleted.

## Hard constraints

- **Single self-contained HTML file** (`index.html`): markup, CSS, and JavaScript in one file. No frameworks, no bundlers, no npm dependencies, no external CDN scripts unless the user asks.
- **No accounts or logins.** There are no parent or child accounts. Do not add sign-up, sign-in, email, or a backend unless the user explicitly asks.
- **No collection of personal data.** Store progress only in `localStorage` on the device. Do not send anything to a server, add analytics, or add ads.
- **Works offline** once the file is opened.
- **Works on touch screens and desktops.** Use pointer events; keep tap targets at least about 64px.
- **Respect `prefers-reduced-motion`.** The existing media query disables animations; keep that behaviour for any new animation.

## Design principles

1. **Warmth over correctness flags.** Wrong answers get a soft "try again" and a gentle sound, never a red X, a buzzer, or a score penalty.
2. **Every tap responds.** Each interactive element should give immediate feedback: a sound, a motion, or a visual change.
3. **Sound is a feature.** Sounds are generated with the Web Audio API (`pop`, `chime`, `buzz`) so no audio files are needed. Spoken prompts use `speechSynthesis`. The sound toggle must silence both.
4. **Little reading.** Use pictures, big letters, and spoken prompts. Keep on-screen text to a few words.
5. **Short sessions, clear stop points.** Keep activities short. Don't add timers, leaderboards, or streak-loss mechanics that pressure children.
6. **One art direction.** Stick to the copybook look above. Avoid gradients, glossy buttons, rainbow palettes, and emoji in the interface chrome (picture stickers for the letter words are the only emoji). Keep text high-contrast.
7. **Accessible basics.** Real `<button>` elements, `aria-label`s on icon-only controls, visible focus rings, and `aria-live` for feedback text.

## Code conventions

- Keep the existing structure: one `<section class="screen">` per screen, with navigation handled by `go(id)` and `data-go` attributes.
- Shared helpers: `$`, `$$`, `randInt`, `shuffle`, `pop`, `chime`, `buzz`, `say`, `reward`, `save`, `updateStars`.
- Persist all progress through `state` and `save()`. Keep the `KEY` value stable (`littleLearners.v1`) so existing progress survives edits; bump it only if the data shape changes incompatibly.
- Use `const`/`let`, plain ES2017+ JavaScript, and no `innerHTML` with user-supplied text (there is none today; keep it that way).
- Put new letter, number, or word data in the existing `LETTERS` array or a similarly named constant near the top of the script.
- Keep CSS grouped by section (top bar, shared components, home, each game, animations) with the same comment style.
- Prefer small, readable functions over clever one-liners.

## Learning content

- **Letters:** A–Z with a picture and a word each (`LETTERS` array). Tapping a letter shows and says "X is for Word".
- **Sounds:** the child picks which picture starts with a given letter from three choices.
- **Trace:** the child traces a letter outline. Completion is judged by the share of the letter's outline covered by strokes (`computeEdge`, `checkTrace`, threshold about 50%). Tune the threshold and tolerance (`R2`) only after testing with real touch input.
- **Numbers:** visual multiplication for tables 2–5, showing groups of stars, with one correct and two nearby wrong answers.
- **Progress:** stars, letters met, letters traced, and first-try accuracy. Counted on the device only.

## Things to avoid

- Adding a parent login, child profiles, or any server-side storage.
- Adding speech recognition or Whisper without asking; it needs a backend and an API key and is out of scope for the hackathon.
- Using real names, photos, or copyrighted characters or music.
- Adding streak penalties, countdowns, or anything that encourages long screen time.
- Reformatting or rewriting the whole file when a small change will do.

## How to work on it

1. Read `index.html` before editing. Make the smallest change that does the job.
2. After any JavaScript change, check syntax: extract the `<script>` block and run `node --check` on it.
3. Test in a browser by opening the file: tap every tile, play one round of each game, check that the sound toggle silences sounds and speech, and check that stars persist after a refresh.
4. Test tracing on a touch device if possible.
5. Report back in plain language: what changed, what was tested, and what still needs a human check (voice quality, tracing feel, tablet layout).

## Next steps (ideas, in rough priority)

- Polish the mascot's reactions on each screen (cheer on correct answers, shrug gently on wrong).
- Add more letter pictures and a few more games, if time allows.
- Add a simple "Sound with the letter" game where the child hears a sound and taps the matching letter.
- Add a daily "one more star" goal in the grown-up panel, without any penalty for missing it.
- Consider printable tracing sheets for offline practice.

## Mascot (Momo)
- Momo is a supplied raster picture (background removed, embedded as a base64 WebP in `MOMO_IMG`). Do not redraw him as SVG.
- Tap zones are invisible `.hit` spans positioned in percent over the picture (`HITS` array): head, earL, earR, belly, book, armL, feet. Each maps to a sound, a whole-body animation and a spoken line in `TALK`.
- Letter taps are silent (small star bump). The stamp only shows for badges, the daily goal and quiz/maths answers, in the bottom-right corner.

## Voice (approved, no backend)
- Uses the browser Web Speech API (`SpeechRecognition`), push-to-talk only: nothing listens until a tap. Hidden automatically where unsupported (e.g. Firefox); every voice action has a tap equivalent.
- Nav mic button: voice commands (next, again, back, letters, sounds, trace, numbers, Momo, progress, mute, show me B, help) via `runCommand`.
- "Say it" in Letters: Momo asks, listens, matches against `LETTER_SOUNDS` (e.g. B = b/be/bee) or the picture word. Two tries, then gently tells the answer. No penalty for misses.
- "Answer out loud" in Sounds and Numbers: matches the picture name or number (`parseNum`).
- Recognition waits until Momo finishes speaking (`say(..., onend)`) so he does not hear himself.
- Chrome/Safari send the short recording to their own speech service; this site stores nothing. This is stated in the Grown-ups section. Whisper-in-browser (offline) is a possible later upgrade.

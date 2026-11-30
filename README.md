# Little Learners

**Live site: https://little-learners-plum.vercel.app**

A children's early-learning website (ages 3 to 8): letters, sounds, tracing, times tables, Momo the panda, and optional voice (say the letter, answer out loud, spoken commands). One HTML file, no backend, no sign-up, no secret keys.

## Run with Docker (one command)

```bash
docker compose up --build
```

Then open http://localhost:3000. The main screen shows without any keys or `.env` file.

## Run without Docker

Open `index.html` in a browser, or run `python3 -m http.server 3000` in this folder.

## Notes

- Voice uses the browser's built-in speech features (Chrome and Safari). The microphone only listens after a tap, and every voice action also works by tapping. Microphone access needs `https` or `localhost`.
- No environment variables are needed. `.env.example` only lists optional future placeholders.
- Progress is saved on the device only (`localStorage`).

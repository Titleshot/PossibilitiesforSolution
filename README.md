# Dear Neighbor Micro-Fund (Avila University)

React + Vite + TypeScript + Tailwind — prototype dashboard.

## Upload to GitHub (drag and drop, `main` branch)

Do **not** drag your whole project folder from the desktop: that includes `node_modules` (huge) and GitHub’s uploader will fail or time out.

1. In this project folder, run **one** of these:
   - **PowerShell:** `.\prepare-github-upload.ps1`
   - **Or:** `npm run prepare-github-upload`
2. Open the new **`github-upload`** folder (next to this README).
3. On GitHub: open your repo → **Add file** → **Upload files**.
4. Go inside **`github-upload`**, select **everything** (`Ctrl+A`), drag it into the upload area (or use “choose your files”).
5. Commit message: e.g. `Initial upload` → **Commit changes** to **`main`**.

You should see `package.json`, `src/`, `public/`, etc. You do **not** need the `dist` folder; anyone can run `npm install` and `npm run build` after cloning.

## Run locally

```bash
npm install
npm run dev
```

Open the URL Vite prints (e.g. `http://localhost:5173`). Do not open `index.html` directly from the file system.

## Build

```bash
npm run build
```

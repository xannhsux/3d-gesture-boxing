# Deployment Guide

## Option 1: GitHub Pages

### Create a GitHub Repository

Run these commands from the project directory. Initialize Git only if the project does not already have its own repository:

```bash
git init
git add .
git commit -m "Initial commit - 3D Gesture Punching Game"
```

Create a repository on GitHub, for example `3d-gesture-boxing`. Leave "Initialize with README" unchecked.

### Push to GitHub

Replace `YOUR_USERNAME` with your GitHub username:

```bash
git remote add origin https://github.com/YOUR_USERNAME/3d-gesture-boxing.git
git branch -M main
git push -u origin main
```

If an `origin` remote already exists, update its URL instead of adding it again:

```bash
git remote set-url origin https://github.com/YOUR_USERNAME/3d-gesture-boxing.git
```

### Enable GitHub Pages

1. Open the repository's **Settings > Pages**.
2. Select deployment from the `main` branch and repository root.
3. Save and wait for deployment to finish.
4. Open the published URL, typically `https://YOUR_USERNAME.github.io/3d-gesture-boxing/`.

## Option 2: Vercel

Install the Vercel CLI:

```bash
npm install -g vercel
```

From the project directory, run:

```bash
vercel
```

Follow the prompts to sign in, confirm the project settings, and deploy. Vercel provides the deployment URL when the process completes.

## Option 3: Netlify

1. Visit [Netlify](https://netlify.com) and sign in or create an account.
2. Drag the project folder into Netlify Drop.
3. Wait for deployment and open the generated URL.

## Before Deploying

- Keep the application files and model assets together.
- Use `index.html` as the entry point.
- Preserve relative paths such as `./game.js` and `./style.css`.
- Use a browser with camera access and ES module support.
- Serve the deployed game over HTTPS so camera access is available.

## Sharing the Game

Share the published HTTPS URL with other players.

Players must allow camera access. Initial loading requires downloading the models and external libraries, so loading time depends on the network connection.

## Updating the Game

### GitHub Pages

Review the files before committing, then run:

```bash
git add .
git commit -m "Update game"
git push
```

Wait for the deployment to finish before testing the updated site.

### Vercel

```bash
vercel --prod
```

### Netlify

Upload the updated folder again or use the Netlify CLI.

## Custom Domains

To connect a custom domain:

1. Obtain a domain from a registrar.
2. Add the domain in the hosting platform's settings.
3. Configure its DNS records according to the platform's instructions.

## Documentation

- [GitHub Pages documentation](https://docs.github.com/en/pages)
- [Vercel documentation](https://vercel.com/docs)
- [Netlify documentation](https://docs.netlify.com)

# Deployment instructions

Prepared only. Use the committed `site/` folder as the publish directory. Internal links are relative.

## Cloudflare Pages direct upload

1. From the repository root, sign in and create a Direct Upload project.
   Choose `main` as the production branch if prompted.

   ```sh
   npx wrangler login
   npx wrangler pages project create
   ```

2. Upload the committed files.

   ```sh
   npx wrangler pages deploy site --project-name <name>
   ```

   Replace `<name>` with the Pages project name.

For Git integration, create a Pages project linked to the Git host in the dashboard.
Choose `main` for the production branch, use no framework preset, leave the build
command blank, and set the build output directory to `site`.

[Cloudflare Pages Direct Upload](https://developers.cloudflare.com/pages/get-started/direct-upload/)
and [Git integration](https://developers.cloudflare.com/pages/get-started/git-integration/).

## GitHub Pages

1. From a normal Git checkout, sign in to GitHub CLI and create the public repository.

   ```sh
   gh repo create malaysia-law-lean-public --public --source=. --remote=origin
   git push -u origin main
   ```

2. In the repository's **Settings → Pages**, select **GitHub Actions** as the source.
3. In **Actions → Publish static findings**, choose **Run workflow** on `main`.
   The manual workflow uploads `site/` and deploys the artifact.

[GitHub Pages custom workflows](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages).

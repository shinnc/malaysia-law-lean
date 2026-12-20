# Deployment instructions

The committed `site/` folder is the publish directory. The hosting choice is Cloudflare Pages, project `malaysia-law-lean`, served at https://malaysia-law-lean.pages.dev/. The public source repository is https://github.com/shinnc/malaysia-law-lean. Internal links are relative.

## Cloudflare Pages direct upload

1. From the repository root, sign in and create a Direct Upload project.
   Choose `main` as the production branch if prompted.

   ```sh
   npx wrangler login
   npx wrangler pages project create malaysia-law-lean --production-branch main
   ```

2. Upload the committed files.

   ```sh
   npx wrangler pages deploy site --project-name malaysia-law-lean --branch main
   ```

For Git integration, create a Pages project linked to the Git host in the dashboard.
Choose `main` for the production branch, use no framework preset, leave the build
command blank, and set the build output directory to `site`.

[Cloudflare Pages Direct Upload](https://developers.cloudflare.com/pages/get-started/direct-upload/)
and [Git integration](https://developers.cloudflare.com/pages/get-started/git-integration/).

## GitHub Pages

1. From a normal Git checkout, sign in to GitHub CLI and create the public repository.

   ```sh
   gh repo create malaysia-law-lean --public --source=. --remote=origin
   git push -u origin main
   ```

2. In the repository's **Settings → Pages**, select **GitHub Actions** as the source.
3. In **Actions → Publish static findings**, choose **Run workflow** on `main`.
   The manual workflow runs **Check public findings** on the selected commit.
   It uploads and deploys `site/` only if both the site and Lean checks pass.

[GitHub Pages custom workflows](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages).

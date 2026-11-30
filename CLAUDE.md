# claude2x

Single-file promo status page (`src/index.html`), archived promos in subfolders (`src/march/`). `./build.sh` minifies to `dist/`; `./build.sh --deploy` publishes to Cloudflare Pages (claude2x.com) — always ask before deploying.

## Pushing to GitHub

The keychain/default `gh` account has no write access to this repo — pushes fail with 403 as the wrong user. Push with the k33bs account without touching global config:

```sh
gh auth switch -u k33bs
git -c credential.helper= -c 'credential.helper=!gh auth git-credential' push origin main
gh auth switch -u <your usual account>   # restore
```

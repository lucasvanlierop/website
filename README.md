# lucasvanlierop.nl

Website about my freelance developer activities, generated with [Zola](https://www.getzola.org/).

## Structure

- `content/` pages and blog posts (`content/blog/`), drafts have `draft = true`
- `templates/` Tera templates
- `sass/` stylesheets (compiled by Zola)
- `static/` images, favicon, `.htaccess`

## Usage

- `make serve` local preview on http://127.0.0.1:1111 (including drafts)
- `make build` build to `public/`
- `make new-post TITLE="My new post"` create a draft post
- `make deploy` build and upload `public/` via FTP (needs `lftp` and a `.env` with `FTP_HOST`, `FTP_USER`, `FTP_PASSWORD`, optionally `FTP_REMOTE_DIR`, default `/www`)

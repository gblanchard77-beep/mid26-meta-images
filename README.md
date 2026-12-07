# mid26-meta-images

Tiny authenticated image host for short-lived MID26 JPEGs that Meta Graph fetches.
Separate from kcwt-meta-images and hmeworx-meta-images. Public reads live at `/mid26/i/<64hex>.jpg`.

## Env (names only)

| Name | Purpose |
| --- | --- |
| `MID26_META_IMAGES_SECRET` | Shared secret for `POST /upload` and `DELETE /mid26/i/<id>.jpg` |
| `MID26_META_IMAGES_PUBLIC_BASE` | Public https origin returned in upload JSON |
| `PORT` | Listen port (Railway sets) |
| `DATA_DIR` | File store (default `/data/mid26`) |

## Routes

- `POST /upload` + `X-Auth-Secret` → `{"id","url"}` for `/mid26/i/<64 hex>.jpg`
- `GET /mid26/i/<64 hex>.jpg` → image or 404
- `DELETE /mid26/i/<64 hex>.jpg` + `X-Auth-Secret` → 204
- `GET /health` → `ok`
- Anything else → 404 (no listing)

No custom domain. Default `*.up.railway.app` only.

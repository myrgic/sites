# myrgic-com

myrgic.com: the front page, `/chaz/`, `/research/`, `/oscine/` and the Isles' handover page.

The front page is plain HTML in the public look (`packages/brand-tokens/sea.css`). It needs no script and loads nothing
from other sites. Where scripts run, the still picture of the mark gives way to the live one.

| | |
|---|---|
| `src/index.html` | The front page |
| `src/media/harbour.webp`, `harbour-tall.webp`, `isles.webp` | Pictures from the game, the same as on [myrgic.com/isles](https://myrgic.com/isles/) |
| `src/media/mark.webp`, `icon.png` | The mark, drawn by `eigen-form.js` and saved |
| `src/media/share.jpg` | What a link to the site shows in a chat, 1200 x 630 |

`bash apps/myrgic-com/build.sh` puts `src/`, the drawing library, both style sheets and the fonts into `dist/`. It also
fetches the live `isles-dev/`, because a deploy replaces everything; `SKIP_KEPT=1` leaves that out when you only want to look. Look at
it through a local web server. `site.yaml` says where it is published.

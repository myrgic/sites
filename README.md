# sites

**The source of [myrgic.com](https://myrgic.com), and the four domains that lead to it.**

| Domain | What it does |
|---|---|
| **myrgic.com** | The site |
| myrgic.ai, .dev, .net, .org | Send you to myrgic.com |

The sites are deployed by [CogOS](https://github.com/myrgic/cogos), the lab's own kernel.
Each one is described in a file, and the kernel compares that file with what is live and
publishes the difference. It is a small working example of what the kernel is for.

## Change something

1. Edit the site under `apps/<name>/src/`. myrgic.com is `apps/myrgic-com/`.
2. Build it to look at: `bash apps/myrgic-com/build.sh`, then open `apps/myrgic-com/dist/`
   through a local web server.
3. Open a pull request.
4. After the merge, somebody publishes it from a machine with the kernel installed.
   Merging alone publishes nothing yet.

```bash
cogos reconcile site --dry-run     # what would change
cogos reconcile site               # change it
```

Never edit `myrgic.github.io`, `myrgic.ai`, `myrgic.dev`, `myrgic.net` or `myrgic.org` by
hand. Publishing overwrites them completely.

Some pages under myrgic.com come from repositories of their own:
[/isles](https://github.com/myrgic/isles),
[/eigen-form](https://github.com/myrgic/eigen-form) and
[/monengine](https://github.com/myrgic/monengine).

## How it works

Each site has a `site.yaml` with its domain, how to build it and where it goes. The
kernel's site provider reads those files, asks GitHub what is published now, plans the
difference, runs `build.sh`, checks the result for anything private, and pushes it with
its `CNAME`. The state it remembers can be rebuilt from what is live.

```
apps/<name>/
  site.yaml          domain, build, target
  build.sh           src/ to dist/
  src/
packages/
  brand-tokens/      colors and type, as CSS
  eigen-form/        a copy of the drawing library behind the mark
.cog/config/site/    what the provider remembers, explained in its README
```

## License

MIT.

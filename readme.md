<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="static/img/interrupt-wordmark-on-dark.png">
    <img width="300" alt="Interrupt" src="static/img/interrupt-wordmark.png">
  </picture>
</p>

Interrupt is a community for embedded software makers and professionals alike.

- [Interrupt Slack Channel](https://interrupt.memfault.com/slack)
- [Interrupt Discourse](https://community.memfault.com/)

## Contributing

Interrupt welcomes submissions on embedded software topics.

Prior to getting in touch, you should get yourself acquainted with our
[Code of Conduct](https://interrupt.memfault.com/code-of-conduct).

To submit your content, use the form on our
[Contributing](https://interrupt.memfault.com/contributing) page, or open a pull
request!

## Running

The site is built with [Zola](https://www.getzola.org/), a single binary with no
other dependencies.

1. [Install Zola](https://www.getzola.org/documentation/getting-started/installation/)
   (for example `brew install zola`). The production build pins the version in
   `cloudflare_build.sh`.
2. Clone the repo and serve it:

   ```bash
   $ git clone https://github.com/memfault/interrupt.git
   $ cd interrupt
   $ zola serve --drafts
   ```

   The site is at [http://127.0.0.1:1111](http://127.0.0.1:1111) and reloads
   as you edit.

`zola build` writes the site to `public/` and fails on broken internal links,
including links to headings in other posts.

### Layout

- `content/blog/`: posts, named `YYYY-MM-DD-slug.md`. Drafts have no date
  prefix, and carry `draft: true` and a `date:` (the expected publish date) in
  their front matter. Start from `post-templates/`.
- `data/authors.yml`: author bios, keyed by the name used in a post's
  `taxonomies.authors`.
- `templates/`: page templates ([Tera](https://keats.github.io/tera/docs/)).
- `sass/`: styles. `static/`: images, scripts, fonts and `_redirects`.

### Linters

Optionally, to run the linters, you'll need `yarn` (easy way is via
[`volta`](https://volta.sh/)). Install the dependencies, which also installs
the git hooks:

```bash
$ yarn install
```

## Acknowledgements

Interrupt's original design was based on the Emerald theme by
[Jacopo Rabolini](https://www.jacoporabolini.com/). Emerald is available on
[Github](https://github.com/KingFelix/emerald).

---

Interrupt is sponsored and edited by
[Nordic Semiconductor](https://www.nordicsemi.com/). The Memfault team that
started Interrupt is now part of the
[nRF Cloud](https://nrfcloud.nordicsemi.com/) team at Nordic Semiconductor.

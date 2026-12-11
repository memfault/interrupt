---
title: Contributing
---

# Contributing

Interrupt is first and foremost a community of embedded software engineers, and
as such we'd be thrilled to showcase your work, promote your projects, and learn
from your experiences.

We welcome all embedded software content, from beginner tutorials to bleeding
edge technology demonstrations.

We believe good technical content is worth paying for, so we will gladly
compensate you for your time spent writing for Interrupt. We also provide
editorial support, and promote your posts across social media and our
newsletter.

To get in touch about contributing, simply submit the form below. You may also
open a pull request on [Github](https://github.com/memfault/interrupt).

<div class="contribute-section container">
  <iframe class="form" src="https://docs.google.com/forms/d/e/1FAIpQLSfOrn7QxNZmuIDhHYf_aSbVzd-zUZUxHiPc56ecukt53LhWJw/viewform?embedded=true" frameborder="0" marginheight="0" marginwidth="0">Loading...</iframe>
</div>

## Post formatting

This blog is built with [Zola](https://www.getzola.org/), and posts are written
in [Markdown](https://www.markdownguide.org/cheat-sheet). Posts live in
`content/blog/`, named `YYYY-MM-DD-your-post-title.md`. Start from
`post-templates/post.md`. A draft has no date in its file name, but needs
`draft: true` and a `date:` in its front matter.

A few things to note:

- Excerpts are identified with comment tags. For example:

  ```markdown
  This is not in the excerpt

  <!-- excerpt start -->

  This is in the excerpt

  <!-- excerpt end -->
  ```

- Put `<!-- toc -->` where the table of contents should appear.
- Images go in `static/img/` and are referenced as `/img/...`.
- Link to another post by its file name, for example
  `[Linker scripts](@/blog/2019-06-25-how-to-write-linker-scripts-for-firmware.md)`.
  The build fails if the file doesn't exist.
- Specify a language for syntax highlighting:

  ```c
  int foo(void) {
    return 0;
  }
  ```

## Byline

Please submit your bio & photo in the same pull request as your first post.

Photos should go under `static/img/author`, while your information should go
in `data/authors.yml`.

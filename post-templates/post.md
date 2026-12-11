---
# Template for Interrupt posts. See recent posts in content/blog/ for more
# patterns.
#
# Submit a post as a draft: copy this file to content/blog/my-post.md and keep
# `draft: true` and a `date:` (the expected publish date; Zola skips drafts
# without one). `zola serve --drafts` shows it locally. On the publish date it is
# renamed to content/blog/YYYY-MM-DD-my-post.md and `draft:`/`date:` are removed.
title: Post Title
description: Post Description (~140 words, used for discoverability and SEO)
draft: true
date: 2026-01-01
taxonomies:
  tags: [example-tag]
  authors: [tyler]
---

A little bit of background of why the reader should read this post.

<!-- excerpt start -->

Excerpt Content

<!-- excerpt end -->

Optional motivation to continue onwards

{{ newsletter() }}

<!-- toc -->

## Primary Section 1

## Conclusion

<!-- Interrupt Keep START -->

{{ newsletter() }}

{{ submit_pr() }}

<!-- Interrupt Keep END -->

## References

<!-- prettier-ignore-start -->

[^reference_key]: [Post Title](https://example.com)

<!-- prettier-ignore-end -->

---
name: publish-article
description:
  Publish an Interrupt draft. Renames a user-named draft in content/blog/ to its
  dated file name and clears `draft: true` after auditing it against the publishing checklist in
  .gitmessage-publish-article and proposing fixes. Use when the user asks to
  publish, ship, or promote a draft article.
---

# Publish an article

Takes one draft from `content/blog/` (a file with `draft: true`, a `date:` and
no date prefix), audits it against the publishing checklist, proposes fixes, and
renames it to `content/blog/YYYY-MM-DD-<slug>.md` with `draft:` and `date:`
removed from its front matter. The user is the gatekeeper: every
file change (edits, rename, move) is shown as a proposal first and applied only
after the user approves it.

The checklist lives in `.gitmessage-publish-article` at the repo root. Read it
at the start of every run; it is the source of truth for which items to check.
The per-item guidance below explains how to check each one. If the file holds an
item this skill does not describe, check it with your best judgement and say so
in the report.

## Steps

1. **Resolve the draft.** Use the draft the user named. If they named none, or
   the name matches more than one file, list the drafts in `content/blog/`
   (files with `draft: true`) and ask which one. Done when you have one existing
   file path.

2. **Settle the publish date and slug.** Ask the user for the publish date,
   offering today's date as the default. Propose a slug (see "URL" below). Done
   when the user has confirmed both, which fixes the target path
   `content/blog/YYYY-MM-DD-<slug>.md`.

3. **Audit.** Read `.gitmessage-publish-article`, the whole draft, and
   `data/authors.yml`. Check the draft against every checklist item using the
   guidance below. Done when every item has a status: pass, fail (with a
   concrete proposed change), or needs-human (something you cannot verify, such
   as how an image looks, with the reason).

4. **Propose.** Show the user a report: one row per checklist item with its
   status, then each proposed change as a before/after snippet, numbered. Ask
   the user to approve, reject, or amend each change (they may approve all at
   once). Done when every proposed change has an explicit answer.

5. **Apply.** Move the file with
   `git mv content/blog/<draft>.md content/blog/YYYY-MM-DD-<slug>.md`, remove
   `draft:` and `date:` from its front matter, then apply the approved changes and
   only those. If the user rejected the move itself, stop
   here and report.

6. **Verify.** Run `yarn prettier --write --prose-wrap=always <post>` and
   `yarn typos --config _typos.toml <post>` (the same checks the pre-commit hook
   runs) and propose fixes for any typos it reports, back through step 4. Offer
   to build the site locally (`zola serve`) so the user can eyeball images and
   code blocks. `zola build` also fails on broken internal links and anchors.

7. **Hand off.** Fill in `.gitmessage-publish-article` as a ready-to-use commit
   / PR message: article title, author's GitHub handle from `authors.yml`, and
   each checklist box ticked (`[x]`) only for items that passed or that the user
   confirmed. Leave unverified boxes unticked and list them. Show the message;
   commit, push, or open a PR only if the user asks.

## Checklist guidance

Repo facts the checks rely on:

- The site is built with Zola. Posts are served at `/blog/<slug>/`, where the
  slug is the filename after the date. The filename is the URL.
- Front matter (YAML) used by recent posts: `title`, `description`, and
  `taxonomies` with `tags: [...]` and `authors: [<key>]`. The publish date comes
  from the filename; a `date:` key in front matter overrides it.
- Internal links use `@/blog/YYYY-MM-DD-slug.md` (optionally with `#anchor`).
  Images use `/img/path/under/img`, served from `static/img/<path>`.
- Headings can carry attributes: `## Title {#custom-id .no_toc}`. `.no_toc`
  keeps a heading out of the table of contents (`<!-- toc -->`).
- The excerpt sits between `<!-- excerpt start -->` and `<!-- excerpt end -->`.

### Date

The filename date equals the confirmed publish date. Any `date:` front matter
key agrees with it or is proposed for removal.

### URL

The slug is lowercase, hyphen-separated, short (2 to 6 words), and carries the
article's main keyword. Draft markers (`draft_`, `wip`, underscores) are gone.
No existing file in `content/blog/` uses the same slug, and the slug is not a
source path in `static/_redirects`.

### Markdown file name

`content/blog/YYYY-MM-DD-<slug>.md`, date and slug as settled in step 2, with
no `draft:` or `date:` left in the front matter.

### Title optimized for SEO

Roughly 50 to 65 characters, main keyword near the front, specific about what
the reader gets. If it falls short, propose one or two alternatives and keep the
author's voice.

### Tags

A `taxonomies.tags` list exists with 3 to 6 lowercase tags. Prefer tags already
used in `content/blog/` (see `/tags/` in a local build) over new spellings of the same idea; flag any
new tag so the user can confirm it.

### Meta description

A `description:` exists, is a quoted one-to-two sentence summary, contains the
main keyword, and is similar in length to the descriptions of the last few
posts. No placeholder text from `post-templates/post.md`.

### Full author info

The `taxonomies.authors` key exists in `data/authors.yml`, and that entry has
`name`, `image` (the file exists under `static/img/`), `blurb`, and at least one of `web`,
`github`, `linkedin`, or `twitter`. If the entry is missing or incomplete,
propose the addition to `authors.yml` and ask the user for any details you do
not have; never invent them.

### Excerpt

Both excerpt markers are present, the excerpt reads on its own as a teaser for
the article, and it matches what the article delivers.

### Links work

Collect every link. For external URLs, request each with
`curl -sSL -o /dev/null -w '%{http_code}' --max-time 15 <url>` and report
anything that is not 2xx (some sites reject bots; mark those needs-human). For
`@/blog/...` links, `zola build` checks them; relative `/blog/...` links must
match a file in `content/blog/`. Flag links to localhost, staging hosts, or
drafts.

### Images rendered

Every `/img/...` path resolves to an existing file under `static/img/`, each image has alt
text, and image files live under a folder named after the article. Mark how they
look as needs-human and point the user at the local build.

### Code snippets rendered

Code fences are balanced and carry a language tag. Zola only treats
`{{ name(...) }}` and `{% name(...) %}` as shortcodes, so most template syntax
in code is safe; if a snippet does call something that looks like a shortcode,
`zola build` fails and the snippet needs `{{/*` `*/}}` escaping.

### Cross-linked to relevant articles

Search `content/blog/` by the article's tags and key terms for related articles and
series parts. Propose specific `@/blog/...` links at the sentences where
they fit. Separately, list older posts that would benefit from linking to this
one, as an optional follow-up the user can accept or skip.

# Old-domain redirect

This folder is a separate site that redirects `interrupt.memfault.com` to
`interrupt.nordicsemi.com`, keeping the path. It is not part of the main Zola
site, which ignores this folder.

## Making changes

Edit `public/_redirects` and merge to `master`. Cloudflare deploys it
automatically. Changes outside this folder don't trigger a redirect deploy.

## Checking it

```sh
curl -sI https://interrupt.memfault.com/blog/firmware-shell
```

This should return the redirect status and
`location: https://interrupt.nordicsemi.com/blog/firmware-shell`.

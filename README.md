# nethost/node

## Overview

**nethost/node** publishes distroless Node.js runtime mirrors and Debian-based Node.js images. The `debian-26` build packages the official Node.js v26.14.0 binaries for Linux amd64 and arm64.

---

## Image families

- **Distroless runtime tags**: The root `Makefile` mirrors the configured `gcr.io/distroless/nodejsXX-debianYY` images. These tags omit a shell, package managers, and debugging tools.
- **Debian slim tag**: `nethost/node:26-slim` uses Node.js v26.14.0 with the shell, npm, and development toolchain from `nethost/debian:13-slim`.
- **Debian base tags**: `nethost/node:26-base` uses Node.js v26.14.0 on `nethost/debian:13-base`. `nethost/node:26` points to the same multi-platform image index as `nethost/node:26-base`.

---

## Use Node 26

Build with the slim image and run with the base image:

```Dockerfile
FROM nethost/node:26-slim AS builder
WORKDIR /app
COPY . .
RUN npm ci && npm run build

FROM nethost/node:26-base
WORKDIR /app
COPY --from=builder /app /app
CMD ["app.js"]
```

The `nethost/node:26` tag is an alias for `nethost/node:26-base`.

---

## Build and publish

Run `debian-26/build.sh --print` to inspect the Buildx targets. The default target builds `:26-base` and `:26`; add `--push` to publish them to the configured registries. Use `debian-26/build.sh slim` to build `:26-slim`.

For a Node.js patch update, change the version and upstream image digest in both Dockerfiles together with the version in `debian-26/docker-bake.hcl`. Each image checks the installed Node.js version during the build.

---

## Runtime notes

- `:26-base` and `:26` do not include a shell, npm, or debugging tools. Install dependencies with `:26-slim`, then copy `node_modules` and application files into the base runtime.
- The root `Makefile` continues to manage the configured distroless runtime tags.
- Send application logs to stdout/stderr. For troubleshooting, use a debug sidecar or an ephemeral container provided by your orchestrator.

---

## References

- [GoogleContainerTools/distroless (GitHub)](https://github.com/GoogleContainerTools/distroless)
- [Distroless images: best practices (Google Cloud Blog)](https://cloud.google.com/blog/products/containers-kubernetes/introducing-distroless-container-images)

---

## License

These images are fully compatible with and follow the licensing of [Google’s distroless nodejs-debian images](https://github.com/GoogleContainerTools/distroless).

---

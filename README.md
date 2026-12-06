# nethost/node

## Overview

**nethost/node** publishes distroless Node.js runtime mirrors and Debian-based Node.js images. The `debian-26` build packages the official Node.js v26.14.0 binaries on `nethost/debian:13-slim` as `nethost/node:26-slim` for Linux amd64 and arm64.

---

## Image families

- **Distroless runtime tags**: The root `Makefile` mirrors the configured `gcr.io/distroless/nodejsXX-debianYY` images. These tags omit a shell, package managers, and debugging tools.
- **Debian slim tag**: `nethost/node:26-slim` uses Node.js v26.14.0 with the shell and development toolchain from `nethost/debian:13-slim`. It includes npm.

---

## Use Node 26 slim

Use the image to install dependencies and compile an application:

```Dockerfile
# Build the application
FROM nethost/node:26-slim AS builder
WORKDIR /app
COPY . .
RUN npm install && npm run build
```

The root `Makefile` continues to manage the configured distroless runtime tags.

---

## Build and publish

Run `debian-26/build.sh --print` to inspect the Buildx targets. Run `debian-26/build.sh` to build, and add `--push` only when you intend to publish to the configured registries.

For a Node.js patch update, change the version and upstream image digest in `debian-26/Dockerfile` together with the version in `debian-26/docker-bake.hcl`. The Dockerfile checks the installed Node.js version during the build.

---

## Distroless runtime notes

- These images do not include a shell (`sh`/`bash`), npm, or debugging tools.
- Install dependencies during the build phase, then copy `node_modules` and configuration files into the runtime image.
- Send application logs to stdout/stderr. For troubleshooting, use a debug sidecar or an ephemeral container provided by your orchestrator.

---

## References

- [GoogleContainerTools/distroless (GitHub)](https://github.com/GoogleContainerTools/distroless)
- [Distroless images: best practices (Google Cloud Blog)](https://cloud.google.com/blog/products/containers-kubernetes/introducing-distroless-container-images)

---

## License

These images are fully compatible with and follow the licensing of [Google’s distroless nodejs-debian images](https://github.com/GoogleContainerTools/distroless).

---

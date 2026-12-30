# The Frontend service: Laminar's own dashboard image, pinned, with a patched Node. The other
# services of this template run stock images.
#
# No Laminar release has a fixed Node yet: v0.3.0 ships 26.11.1, and v0.3.6, the newest on
# 2026-12-30, ships 26.15.0. In every Node 26 before 26.15.1 a JSON body can corrupt the server's
# memory and run code (CVE-2026-143945), so the official 26.15.1 binary for the same Alpine release
# replaces it. Once the dashboard image of a release has Node 26.15.1 or newer (`node --version` in
# it), drop this file and the workflow, and point the Frontend service back at ghcr.io/lmnr-ai/frontend.
#
# Keep this version equal to the AppServer image in template-config.json.

FROM node:26.15.1-alpine3.24 AS node

FROM ghcr.io/lmnr-ai/frontend:v0.3.0
COPY --from=node /usr/local/bin/node /usr/local/bin/node
ENV NODE_VERSION=26.15.1
RUN test "$(node --version)" = "v$NODE_VERSION"

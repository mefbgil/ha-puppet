# HA Puppet — Portainer build wrapper

Builds Puppet from the latest main branch of [balloob/home-assistant-addons](https://github.com/balloob/home-assistant-addons/tree/main/puppet). The wrapper follows the upstream Dockerfile's Node, Chromium, fonts and npm installation choices. Upstream source and its licensing remain with the upstream project.

## Diagnostic deployment

Deploy as a Git-backed Portainer stack using this repository and compose.yaml. The initial stack builds a separate test image and checks JavaScript syntax, then exits. It exposes no ports and mounts no production data. A successful exit does not prove runtime functionality.

Use Pull and redeploy to request a fresh build; no_cache disables build-layer reuse. This wrapper is intended for the legacy builder with a physical local Dockerfile. Production configuration must be verified separately before replacing the existing service.

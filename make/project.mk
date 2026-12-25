# make/project.mk: this project's own settings. The project-standard skill writes it once and never
# overwrites it; edit it freely.
#
# PROJECT    the project's name: its folder in the secrets repo (<PROJECT>/ in it), the prefix of
#            its CI variables and image names. Lowercase letters, digits and '-'.
# PORT_BASE  dev ports are PORT_BASE + an offset per part, so two projects can run `make dev` at once.
# PARTS      one entry per part, `name:kind[:dir]`; dir defaults to name. Every part gets the stage
#            commands of its kind as `make <name>-<verb>`, and the root `make <verb>` runs them all.
#            Kinds: zephyr espidf pio arm-gcc circuitpython hardware cloud-worker web-pages
#                   app-flutter app-tauri app-xcode app-android docker go python
# CI_TEMPLATES_REPO  optional: owner/name of the reusable CI workflows, over the user config's (default
#            mayankgautam-me/ci-templates); scaffold the workflows again after changing it.
# The secrets repo follows the project's GitHub owner, the owner of its git remote origin: <owner>/secrets, checked
# out at ~/.secrets-<owner> (make secrets-doctor names it). Only to use another secrets repo, set both here, with
# ?= so CI's own SECRETS_DIR still wins:
#   SECRETS_DIR    ?= $(HOME)/.secrets-<name>
#   SECRETS_REMOTE ?= https://github.com/<owner>/<repo>.git
#
# Per-part settings are `<part>_<VAR> := value`, for example:
#   firmware_BOARD := nrf9151dk/nrf9151/ns
#   firmware_NCS   := v3.2.1
# A value given on the command line wins: `make firmware-build BOARD=...`.

PROJECT   := mayankgautam-me
PORT_BASE := 8000

PARTS := \
  web:web-pages

# Per-part settings
# what gets deployed: the Astro build output (astro build writes web/dist)
web_OUT := web/dist
# a static-assets Worker (web/wrangler.jsonc) on its custom domain, its only address
web_URL_production := https://mayankgautam.me
# web is production-only (no staging): make web-deploy ENV=production CONFIRM=production deploys it
# dev port of web: PORT_BASE + 0
web_PORT_OFFSET := 0

# The blog posts show other projects' commands: the audit does not check them against this one.
HISTORY_DOCS := web/src/content/blog/

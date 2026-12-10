# CONTEXT

## Purpose
Test harness for package firewalls (e.g. Endor Labs Package Firewall). A tester runs
`npm i endor-transitive-test`; the firewall should block `endor-firewall-test@1.0.0`
(Endor Labs test malware package), which arrives as a transitive dependency.

## App state
- The repo root IS the npm package: `endor-transitive-test@1.0.0`
  - `package.json` depends on `endor-firewall-test` pinned to `1.0.0`
  - `index.js` lazily requires it inside `run()` (never executes on load)
- Not yet published to npm. Not yet pushed to GitHub.

## Folder structure
```
.
├── package.json     # the published package
├── index.js         # the only file shipped (package.json "files")
├── README.md        # consumer + maintainer instructions
├── VULNS.md         # VULN tags (JSON can't hold comments)
├── CONTEXT.md       # this file
├── Dockerfile       # sandboxed tester install (non-root, --ignore-scripts)
└── .gitignore       # excludes .npmrc, lockfiles, node_modules
```
No helper scripts; publishing is done by hand with `npm publish` (see README).

This repo lives at `<workspace>/pfw/endor-transitive-test/`. The parent `pfw/` holds the
local-only firewall `.npmrc` (jose-demo tenant), outside the repo, so it can never be
committed or picked up by `npm publish`.

## Vulnerabilities
| Tag | Location |
|-----|----------|
| `# VULN: Malicious Package` | `package.json` dependency + `index.js` |

## History / decisions
- Started as a 3-layer chain, collapsed to one wrapper: it makes `endor-firewall-test`
  transitive from the tester's side and means only one publish.
- Flattened from `packages/endor-transitive-test/` so the repo root is exactly what ships to
  npm, then nested under `pfw/endor-transitive-test/` so `pfw/` is a parent workspace.
- Lockfile and `.npmrc` are gitignored so testers resolve through their own registry/firewall.
- Host installs of this package are avoided (Endor malware policy hook + workspace rule);
  testing happens in the Docker container.

## Open items
- Confirm `endor-transitive-test` is free on npm (`npm view endor-transitive-test`).
- Add `repository` field after the GitHub repo exists (see README).

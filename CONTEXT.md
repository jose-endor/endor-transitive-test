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
├── README.md        # public-facing: what it is, why, how to test
├── VULNS.md         # VULN tags (JSON can't hold comments)
├── CONTEXT.md       # this file
├── Dockerfile       # sandboxed tester install (non-root, --ignore-scripts)
└── .gitignore       # excludes .npmrc, lockfiles, node_modules
```
No helper scripts; publishing is done by hand with `npm publish` (see Publishing below).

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

## Publishing (maintainer)
Run from this folder. The firewall `.npmrc` lives in the parent `pfw/` dir, so it is not
picked up here.
```sh
npm whoami
npm config get registry          # must be https://registry.npmjs.org/
npm view endor-transitive-test   # E404 means the name is free
npm publish --dry-run            # expect: index.js, package.json, README.md
npm publish --access public      # OTP prompt if 2FA is on
```
- npm versions are immutable; a bad 1.0.0 means shipping 1.0.1.
- npm or scanners may flag a package that depends on known malware; the README states it is
  an intentional test harness.

## Git / GitHub
- Repo: `jose-endor/endor-transitive-test`. Commit with the GitHub noreply email
  (`<id>+jose-endor@users.noreply.github.com`) or pushes are rejected (GH007).

## Open items
- Confirm `endor-transitive-test` is free on npm.
- Add `repository` field to `package.json` once the repo is pushed.

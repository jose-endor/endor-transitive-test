# endor-transitive-test

Test harness for package firewalls. Installing this wrapper package pulls in
`endor-firewall-test@1.0.0` (an Endor Labs test malware package) as a transitive dependency.

```
endor-transitive-test          <- what you install
└─ endor-firewall-test@1.0.0   # VULN: Malicious Package
```

> Intentional test harness. It contains no malicious code of its own; the only
> "bad" part is the dependency on a known test malware package, used to verify
> that a package firewall blocks it.

## Test it (as a consumer)

1. Point npm at your package firewall (your own `.npmrc` / registry config).
2. Install with a clean cache so the firewall is actually consulted:

```sh
mkdir t && cd t && npm init -y
npm i endor-transitive-test --cache "$(mktemp -d)"
```

Expected: a firewall with malware blocking should block/fail on `endor-firewall-test`
even though you never asked for it directly. Check the tree with
`npm ls endor-firewall-test --all`.

Safer: use the included `Dockerfile` (non-root, `--ignore-scripts`):

```sh
docker build --no-cache -t endor-transitive-test .
# or route through your firewall with your own npmrc:
docker build --no-cache --secret id=npmrc,src=$HOME/.npmrc -t endor-transitive-test .
docker run --rm endor-transitive-test
```

## Publish (maintainer)

This repo root is the package; what you see here is what ships (only `index.js` plus
`package.json`/README, per the `files` field).

```sh
npm whoami                         # logged in?
npm config get registry            # must be https://registry.npmjs.org/
npm publish --dry-run              # check the file list
npm publish --access public        # real publish (OTP prompt if 2FA is on)
```

Keep any firewall `.npmrc` outside this repo (e.g. in the parent dir); a project-level
`.npmrc` would redirect the publish.

Files: `VULNS.md` (vuln tags), `CONTEXT.md` (project state).

# VULN: Malicious Package — see `VULNS.md`

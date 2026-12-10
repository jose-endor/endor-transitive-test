# endor-transitive-test

A tiny npm package for testing whether your package firewall or scanner catches
**malware hidden in a transitive dependency**.

It contains no malicious code. Its only job is to depend on
[`endor-firewall-test@1.0.0`](https://www.npmjs.com/package/endor-firewall-test),
a package Endor Labs publishes as test malware. You install this one; the flagged one
arrives indirectly.

```
endor-transitive-test          <- you install this
└─ endor-firewall-test@1.0.0   <- flagged as malware; you never asked for it
```

## Why

Most firewalls block a direct `npm i <bad-package>`. The harder case is a clean-looking
package that pulls a bad one in underneath. This reproduces that case with one command.

## Try it

Point npm at the firewall or scanner you want to test, then install with a clean cache
so the registry is actually consulted:

```sh
mkdir t && cd t && npm init -y
npm i endor-transitive-test --cache "$(mktemp -d)"
```

| Result | Meaning |
|--------|---------|
| Install blocked or fails on `endor-firewall-test` | Transitive malware blocking works |
| Install succeeds | The transitive dependency got through; check your policy |

`npm ls endor-firewall-test --all` shows where it sits in the tree.

## Run it somewhere disposable

The test package is flagged malware, so try it in a throwaway container:

```sh
docker build --no-cache -t endor-transitive-test .
docker run --rm endor-transitive-test
```

To route that install through your own firewall, pass your npmrc:
`docker build --no-cache --secret id=npmrc,src=$HOME/.npmrc -t endor-transitive-test .`

# VULN: Malicious Package — see `VULNS.md`

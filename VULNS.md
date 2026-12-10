# VULNS

| Tag | Where | Description |
|-----|-------|-------------|
| `# VULN: Malicious Package` | `package.json` (dependency), `index.js` | Depends on `endor-firewall-test@1.0.0`, an Endor Labs test malware package. Intentional. Do not remove. |

Dependency chain (JSON manifests can't hold comments, so the tag lives here):

```
endor-transitive-test@1.0.0          <- testers install this
└─ endor-firewall-test@1.0.0         # VULN: Malicious Package
```

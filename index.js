// VULN: Malicious Package — wrapper that depends on endor-firewall-test@1.0.0 (Endor Labs test malware package)
// Testers install THIS package; the malware package arrives as a transitive dependency.
'use strict';

// Lazily require so that merely loading this module does not execute the test package.
function run() {
  return require('endor-firewall-test');
}

module.exports = { run };

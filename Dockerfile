# Disposable sandbox for testers: installs the entry package (which pulls endor-firewall-test).
# Build:  docker build -t endor-transitive-test .
# Run:    docker run --rm endor-transitive-test
# To test YOUR package firewall, pass your own registry config at build time, e.g.:
#   docker build --secret id=npmrc,src=$HOME/.npmrc -t endor-transitive-test .
FROM node:lts-slim

# Non-root user, no host mounts, no credentials baked in.
RUN useradd -m tester
USER tester
WORKDIR /home/tester/app

# --ignore-scripts: never run lifecycle scripts from the test package.
# Optional .npmrc secret lets testers route the install through their own firewall.
RUN --mount=type=secret,id=npmrc,target=/home/tester/.npmrc,uid=1000 \
    npm init -y >/dev/null && \
    npm install --ignore-scripts endor-transitive-test@1.0.0

# Print the dependency tree to prove the 3-layer depth.
CMD ["npm", "ls", "endor-firewall-test", "--all"]

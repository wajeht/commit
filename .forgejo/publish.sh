#!/bin/sh
set -eu

image="git.jaw.dev/wajeht/commit:$FORGEJO_SHA"
auth=$(mktemp -d)
trap 'rm -rf "$auth"' EXIT
export REGISTRY_AUTH_FILE="$auth/auth.json"
printf '%s' "$REGISTRY_TOKEN" | skopeo login --username wajeht --password-stdin git.jaw.dev
unset REGISTRY_TOKEN
skopeo copy --digestfile "$auth/digest" docker-archive:image.tar "docker://$image"
echo "$image@$(cat "$auth/digest")"

#!/bin/bash
# Publish the site to the gh-pages branch, which docs.st.collab.cloud serves.
#
# gh-deploy publishes whatever is checked out, so publishing a branch or an
# out-of-date main would remove pages other people have published.
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(git rev-parse --abbrev-ref HEAD)" != "main" ]; then
    echo "Not on main. Merge your changes first, then publish from main."
    exit 1
fi
if [ -n "$(git status --porcelain)" ]; then
    echo "The working tree has uncommitted changes. Commit (via a PR) or discard them first:"
    git status --short | head -20
    exit 1
fi
git pull -q --ff-only origin main
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
    echo "Local main differs from origin/main. Push or reset it first."
    exit 1
fi

if command -v mkdocs >/dev/null 2>&1; then
    MKDOCS=mkdocs
else
    VENV=${DOCS_VENV:-${HOME}/.cache/docs-st-collab-venv}
    if [ ! -x "${VENV}/bin/mkdocs" ]; then
        echo "mkdocs not installed; creating ${VENV}"
        python3 -m venv "${VENV}"
    fi
    "${VENV}/bin/pip" install -q -r requirements.txt
    MKDOCS=${VENV}/bin/mkdocs
fi

"${MKDOCS}" gh-deploy

# The build rewrites the tracked site/ folder; gh-pages already has the result.
git checkout -- site
git clean -fdq site

PAGE=https://docs.st.collab.cloud/admin/admin-latest-changes/
echo "published $(git rev-parse --short HEAD). The live site can take a minute to update."
echo "Latest Changes: ${PAGE}"
echo "Newest entry in the source: $(grep -m1 '^#### ' docs/admin/admin-latest-changes.md)"

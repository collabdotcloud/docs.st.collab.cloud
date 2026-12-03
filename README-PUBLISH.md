# Shortcut

## Previewing locally

To preview the changes locally, run this command in the repository root directory:

```sh
mkdocs serve
```

Browse to [http://127.0.0.1:8000](http://127.0.0.1:8000)

## Publishing

Merge your changes into `main` (via a pull request) first, then:

```sh
./publish.sh
```

The script:

- only publishes a clean `main` that matches `origin/main`, because `mkdocs gh-deploy` publishes whatever is checked out
  and an outdated checkout would remove pages others have published
- uses `mkdocs` if installed, otherwise creates a venv in `~/.cache/docs-st-collab-venv` from `requirements.txt`
- runs `mkdocs gh-deploy`, then discards the rebuilt `site/` folder so no stray changes are left behind

## Admin app release notes

Every admin-app release needs a `#### YYYY-MM-DD` entry (the release tag's date) in
`docs/admin/admin-latest-changes.md`, merged before the release is built: the msp-admin release script checks for it.

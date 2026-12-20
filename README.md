# AmbientMusic package repository

This repository is a static APT repository for jailbreak package managers such
as Cydia and Zebra. GitHub Pages publishes it at:

`https://wyattx05.github.io/ambientmusic/`

## Publishing packages

1. Add built `.deb` package files to `debs/`.
2. Push the changes to the `main` branch (or run the **Publish package
   repository** workflow manually).
3. Wait for the workflow to finish, then add the repository URL above in your
   package manager.

The workflow builds the `Packages` index, its gzip/bzip2/xz compressed
variants, and the repository `Release` file before deploying the static site.
The `debs/` directory is the package source; generated files are not committed.

## GitHub Pages setup

In the repository's **Settings → Pages**, set the build and deployment source
to **GitHub Actions**. The first workflow run publishes the repository.

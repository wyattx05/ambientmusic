#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
site_dir="${repo_root}/site"

rm -rf "${site_dir}"
mkdir -p "${site_dir}/debs"

while IFS= read -r -d '' package; do
  cp "${package}" "${site_dir}/debs/"
done < <(find "${repo_root}/debs" -maxdepth 1 -type f -name '*.deb' -print0)

(
  cd "${site_dir}"
  dpkg-scanpackages --multiversion debs /dev/null > Packages
  gzip -9 -k Packages
  bzip2 -9 -k Packages
  xz -9 -k Packages
  apt-ftparchive \
    -o APT::FTPArchive::Release::Origin="wyattx05" \
    -o APT::FTPArchive::Release::Label="AmbientMusic" \
    -o APT::FTPArchive::Release::Suite="stable" \
    -o APT::FTPArchive::Release::Codename="stable" \
    -o APT::FTPArchive::Release::Description="AmbientMusic package repository" \
    release . > Release
)

touch "${site_dir}/.nojekyll"

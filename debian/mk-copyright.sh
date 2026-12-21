#!/bin/sh
# Writes debian/copyright from the copyright line in README.md and
# LICENSE.zebra, so the year is kept in README.md only. Run from the
# top of the source tree, by debian/rules and by id-mk-deb-src.sh
# (git-tools) before it builds the source package.
set -e
sed -n '/Copyright/{s/^# //p;q}' README.md > debian/copyright.tmp
if ! grep -q 'Copyright' debian/copyright.tmp; then
    rm -f debian/copyright.tmp
    echo "$0: no Copyright line in README.md" >&2
    exit 1
fi
echo >> debian/copyright.tmp
cat LICENSE.zebra >> debian/copyright.tmp
mv debian/copyright.tmp debian/copyright

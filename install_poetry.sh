#!/bin/bash
set -euo pipefail
set -x

VERSION=1.4.2
# A fixed commit of the script that https://install.python-poetry.org serves, so the checksum
# stays valid when a new installer is released. Update both together.
INSTALLER_COMMIT=73bd82b9d74950d7afff8976f19a3f217a7f2317
INSTALLER_SHA256=75745ca71373a7b22fa150953543f03d826a52f8e4bc4350328a33bddd668026

installer=$(mktemp)
trap 'rm -f "$installer"' EXIT
curl -fsSL "https://raw.githubusercontent.com/python-poetry/install.python-poetry.org/$INSTALLER_COMMIT/install-poetry.py" -o "$installer"
echo "$INSTALLER_SHA256  $installer" | sha256sum --check --strict
python "$installer" -y --version "$VERSION"

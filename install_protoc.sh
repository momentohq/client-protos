#!/bin/bash
set -euo pipefail
set -x

VERSION=3.18.1
# Update together with VERSION. The bin/protoc inside this archive is byte-identical to
# com.google.protobuf:protoc on Maven Central.
SHA256=220bd1704c73dbf4d0a91399a2ecf9d19938b5cd80c8a38839a023d8b87bb772

sudo apt-get -y install zip tree
curl -fsSL "https://github.com/protocolbuffers/protobuf/releases/download/v$VERSION/protoc-$VERSION-linux-x86_64.zip" -o protoc.zip
echo "$SHA256  protoc.zip" | sha256sum --check --strict
unzip -o protoc.zip -d protoc

# The archive's files are not world-readable, so keep them owned by the user who will run protoc.
sudo cp -a protoc/bin/* /usr/local/bin/
sudo cp -a protoc/include/* /usr/local/include/

tree /usr/local/include/google

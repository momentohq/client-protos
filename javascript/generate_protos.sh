#!/bin/bash
set -e
set -x

# Uses the `protoc` on your PATH (CI installs it with ../install_protoc.sh) with the protoc-gen-ts plugin from
# node_modules. We don't use `--js_out`, so protoc doesn't need built-in JavaScript support. We don't
# use the protoc bundled with grpc-tools because its installer depends on a vulnerable version of `tar`.
export PATH="$PWD/node_modules/.bin:$PATH"
protoc -I=../proto -I=/usr/local/include --ts_out=src permissionmessages.proto cacheclient.proto controlclient.proto cachepubsub.proto auth.proto cacheping.proto token.proto leaderboard.proto webhook.proto function_types.proto function.proto

# `function.proto` declares `package function`, but `function` is a reserved word in JS/TS, so protoc-gen-ts
# emits an invalid `export namespace function {`. Rename ONLY the generated TypeScript namespace to
# `function_client`; the gRPC wire package is unchanged — the method paths ("/function.FunctionRegistry/...")
# keep the real `function` package, so routing is unaffected.
perl -0pi -e 's/^export namespace function \{/export namespace function_client {/m' src/function.ts
# Fail loudly if a future protoc-gen-ts changes its output format and the rename silently no-ops (otherwise the
# only symptom is an opaque tsc "reserved word" error).
grep -q '^export namespace function_client {' src/function.ts || { echo 'ERROR: function namespace rename did not apply'; exit 1; }

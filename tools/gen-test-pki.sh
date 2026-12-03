#!/usr/bin/env bash
# Regenerates the static test PKI in tests/testthat/fixtures/pki/.
#
# The fake API server (tests/testthat/fixtures/fake_kubelet.py) needs leaf
# certificates signed by a separate CA: Schannel (curl's TLS backend on
# Windows) refuses a self-signed leaf used as its own trust anchor. These
# keys are for tests only and protect nothing.
#
# usage: tools/gen-test-pki.sh
set -euo pipefail

out="$(cd "$(dirname "$0")/.." && pwd)/tests/testthat/fixtures/pki"
mkdir -p "$out"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
days=36500

ca() { # name, cn
  openssl req -x509 -newkey rsa:2048 -nodes -sha256 -days "$days" \
    -subj "/CN=$2" -keyout "$work/$1-key.pem" -out "$out/$1.pem" \
    -addext "basicConstraints=critical,CA:TRUE" \
    -addext "keyUsage=critical,keyCertSign,cRLSign" 2>/dev/null
}

leaf() { # name, cn, extensions
  openssl req -newkey rsa:2048 -nodes -sha256 -subj "/CN=$2" \
    -keyout "$out/$1-key.pem" -out "$work/$1.csr" 2>/dev/null
  printf '%s\n' "$3" > "$work/$1.ext"
  openssl x509 -req -in "$work/$1.csr" -CA "$out/ca.pem" \
    -CAkey "$work/ca-key.pem" -CAserial "$work/ca.srl" -CAcreateserial -days "$days" -sha256 \
    -extfile "$work/$1.ext" -out "$out/$1.pem" 2>/dev/null
}

ca ca "rk8s test CA"
ca other-ca "rk8s unrelated test CA"
server_ext='basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=serverAuth'
leaf server-127 "127.0.0.1" "$server_ext
subjectAltName=IP:127.0.0.1,DNS:localhost"
leaf server-invalid "kubernetes.invalid" "$server_ext
subjectAltName=DNS:kubernetes.invalid"
leaf client "test-user" 'basicConstraints=critical,CA:FALSE
keyUsage=critical,digitalSignature,keyEncipherment
extendedKeyUsage=clientAuth'

# The CA keys are not kept: rerun this script to change anything.
ls "$out"

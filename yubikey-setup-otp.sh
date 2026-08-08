#!/usr/bin/env bash

set -euo pipefail

usage() {
    cat <<EOF
usage: yubikey-otp-setup.sh [-h] [-n] SLOT

Configures a Yubikey as an OTP device. Outputs the private key to console.
Allows choosing wich OTP slot to use.

Options:

    -h, --help      Display this message
    -n, --dry-run   Don't run commands, only print them out.

EOF
}

dry_run() {
    echo "ykman otp settings --use-numeric-keypad ${1}"
    echo "ykman otp hotp --enter -f -d 6 -c 0 ${1} ${2}"
}

do_configure() {
    echo "Setting 'numeric keypad'..."
    echo ykman otp settings --enter --use-numeric-keypad "${1}"
    ykman otp settings --enter --use-numeric-keypad "${1}"
    echo "Setting 'hotp'..."
    echo ykman otp hotp --enter -f -d 6 -c 0 ${1} "${2}"
    ykman otp hotp --enter -f -d 6 -c 0 ${1} "${2}"
}

quiet() {
    "$@" >/dev/null 2>/dev/null
    return $?
}

die() {
    echo "$*" >&2
    exit 1
}

if [[ " $* " =~ " -h " ]] || [[ " $* " =~ " --help " ]]
then
    usage
    exit 0
fi

quiet command -v openssl || die "'openssl' not found."
quiet command -v ykman || die "'ykman' not found."
quiet command -v base32 || die "'base32' not found."

if [[ "${1:-}" == "--dry-run" ]] || [[ "${1:-}" == "-n" ]]
then
    shift 1
    dryrun="TRUE"
    secretkey="SOME_PRIVATE_SECRET"
else
    secretkey="$(openssl rand -hex 20)"
fi

if [[ "$#" -ne 1 ]]
then
    echo "ERROR: SLOT not defined." >&2
    usage
    exit 1
fi

SLOT="$1"
shift 1

b32key="$(echo -n "${secretkey}" | base32 -x)"

echo "${secretkey}"

echo "--"
echo "${b32key}"
echo "--"

if [[ -n "${dryrun:-}" ]]
then
    dry_run "${SLOT}" "${b32key}"
else
    do_configure "${SLOT}" "${b32key}"
fi

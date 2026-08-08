#!/usr/bin/env python3
"""Encode/decode data as base32."""

import argparse
import base64
import sys


def main():  # pylint: disable=missing-function-docstring
    parser = argparse.ArgumentParser(
        prog="base32",
        description="Encode/decode data as base32",
    )
    parser.add_argument(
        "-b",
        "--break",
        dest="wrap",
        metavar="num",
        type=int,
        default=0,
        help="break encoded output into lines of length num",
    )
    parser.add_argument(
        "-d",
        "-D",
        "--decode",
        action="store_true",
        help="decode input",
    )
    parser.add_argument(
        "-x",
        "--hex",
        action="store_true",
        help="treat input as hexadecimal and convert to its binary value",
    )
    parser.add_argument(
        "-i",
        "--input",
        metavar="in_file",
        default="-",
        help='input file (default: "-" for stdin)',
    )
    parser.add_argument(
        "-o",
        "--output",
        metavar="out_file",
        default="-",
        help='output file (default: "-" for stdout)',
    )

    args = parser.parse_args()

    if args.input == "-":
        data = sys.stdin.buffer.read()
    else:
        with open(args.input, "rb") as f:
            data = f.read()

    if args.hex:
        hex_str = data.decode("ascii").strip()
        data = bytes.fromhex(hex_str)

    if args.decode:
        text = data.decode("ascii").strip()
        result = base64.b32decode(text, casefold=True)
    else:
        encoded = base64.b32encode(data).decode("ascii")
        if args.wrap > 0:
            lines = [
                encoded[i : i + args.wrap] for i in range(0, len(encoded), args.wrap)
            ]
            encoded = "\n".join(lines)
        result = (encoded + "\n").encode("ascii")

    if args.output == "-":
        sys.stdout.buffer.write(result)
    else:
        with open(args.output, "wb") as f:
            f.write(result)


if __name__ == "__main__":
    main()

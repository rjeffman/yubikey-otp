# base32

Encode/decode data as base32. Includes a helper script for configuring YubiKey OTP slots.

## Scripts

### base32

A command-line tool for base32 encoding and decoding.

```
usage: base32 [-h] [-b num] [-d] [-x] [-i in_file] [-o out_file]

Options:
  -b, --break num    Break encoded output into lines of length num
  -d, --decode       Decode input
  -x, --hex          Treat input as hexadecimal and convert to its binary value
  -i, --input file   Input file (default: stdin)
  -o, --output file  Output file (default: stdout)
```

### yubikey-setup-otp.sh

Configures a YubiKey as an OTP device and outputs the private key to the console.

```
usage: yubikey-setup-otp.sh [-h] [-n] SLOT

Options:
  -h, --help      Display help message
  -n, --dry-run   Don't run commands, only print them out
```

## Installation

### Dependencies on Fedora

The `base32` script requires Python 3:

```bash
sudo dnf install python3
```

The `yubikey-setup-otp.sh` script additionally requires `openssl` and `yubikey-manager`:

```bash
sudo dnf install openssl yubikey-manager
```

On macOS you can use homebrew:

```bash
brew install openssl ykman
```

### Installing with pip

Install the `base32` command:

```bash
pip install .
```

To also install development tools (ruff, ty):

```bash
pip install ".[dev]"
```

### Manual installation

Copy `base32.py` to a directory in your `PATH` and make it executable:

```bash
install -m 0755 base32.py /usr/local/bin/base32
```

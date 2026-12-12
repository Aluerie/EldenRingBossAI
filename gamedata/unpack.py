"""Take single files out of Elden Ring's packed archives (Data0-3, DLC), without unpacking the whole game.

Usage: uv run python -m gamedata.unpack "script/*" "chr/c2130*"
Patterns match the archive paths (`*` matches slashes too) and the files land in paths.UNPACKED under the same
path. The game's own folder is only read. With no patterns it takes everything `python -m bossai` needs that isn't
per character: the AI scripts, map events, map layouts and English text.

An archive is a .bhd header, encrypted with RSA, that lists each file by a hash of its path, and a .bdt with the
data. Parts of most files are encrypted with a per-file AES key the header holds. The RSA public keys and the path
list come with Nuxe (paths.NUXE_KEYS)."""

import base64
import struct
from dataclasses import dataclass
from fnmatch import fnmatch

import click
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

from gamedata.paths import GAME, NUXE_KEYS, UNPACKED

ARCHIVES = ("Data0", "Data1", "Data2", "Data3", "DLC")
DEFAULT = ("/script/*", "/event/*", "/map/mapstudio/*", "/msg/engus/*")


@dataclass
class Entry:
    size: int  # without padding
    padded: int
    offset: int
    key: bytes | None
    ranges: list[tuple[int, int]]  # the encrypted parts


def public_key(pem):
    """(modulus, exponent) of a PKCS#1 "RSA PUBLIC KEY" PEM: a DER sequence of two integers."""
    der = base64.b64decode("".join(line for line in pem.splitlines() if not line.startswith("-----")))

    def item(at):
        size, at = der[at + 1], at + 2
        if size & 0x80:
            n = size & 0x7F
            size, at = int.from_bytes(der[at : at + n]), at + n
        return at, at + size

    start, _ = item(0)
    a, b = item(start)
    c, d = item(b)
    return int.from_bytes(der[a:b]), int.from_bytes(der[c:d])


def read_header(archive):
    """{path hash: Entry} from an archive's .bhd."""
    modulus, exponent = public_key((NUXE_KEYS / "Key" / f"{archive}.pem").read_text())
    raw = (GAME / f"{archive}.bhd").read_bytes()
    if raw[:4] != b"BHD5":
        block = (modulus.bit_length() + 7) // 8
        raw = b"".join(
            pow(int.from_bytes(raw[i : i + block]), exponent, modulus).to_bytes(block)[1:]
            for i in range(0, len(raw), block)
        )
    if raw[:4] != b"BHD5":
        raise ValueError(f"{archive}.bhd did not decrypt: is the key for another game version?")
    buckets, buckets_at = struct.unpack_from("<ii", raw, 0x10)
    out = {}
    for b in range(buckets):
        count, at = struct.unpack_from("<ii", raw, buckets_at + 8 * b)
        for i in range(count):
            name, padded, size, offset, _, key_at = struct.unpack_from("<Qiiqqq", raw, at + 40 * i)
            key, ranges = None, []
            if key_at:
                key = raw[key_at : key_at + 16]
                (n,) = struct.unpack_from("<i", raw, key_at + 16)
                ranges = [struct.unpack_from("<qq", raw, key_at + 20 + 16 * r) for r in range(n)]
            out[name] = Entry(size, padded, offset, key, ranges)
    return out


def path_hash(path):
    value = 0
    for c in path.lower():
        value = (value * 0x85 + ord(c)) & 0xFFFFFFFFFFFFFFFF
    return value


def read_entry(bdt, entry):
    bdt.seek(entry.offset)
    data = bytearray(bdt.read(entry.padded))
    for start, end in entry.ranges:
        if entry.key and start != -1 and end != -1 and start != end:
            # The game's file encryption is AES-128 in ECB mode; there is no choice to make here.
            cipher = Cipher(algorithms.AES(entry.key), modes.ECB()).decryptor()
            data[start:end] = cipher.update(bytes(data[start:end])) + cipher.finalize()
    return bytes(data[: entry.size or entry.padded])


@click.command(help="\b\n" + (__doc__ or "").replace("\n\n", "\n\n\b\n"))  # \b: keep the lines as written
@click.argument("patterns", nargs=-1)
def main(patterns):
    wanted = ["/" + p.lstrip("/").lower() for p in patterns or DEFAULT]
    total = 0
    for archive in ARCHIVES:
        listed = (NUXE_KEYS / "Hash" / f"{archive}.txt").read_text(encoding="utf-8").splitlines()
        paths = [p for p in listed if any(fnmatch(p.lower(), w) for w in wanted)]
        if not paths:
            continue
        header, done = read_header(archive), 0
        with open(GAME / f"{archive}.bdt", "rb") as bdt:
            for path in paths:
                entry = header.get(path_hash(path))
                if entry is None:  # the list covers every game version
                    continue
                out = UNPACKED / path.lstrip("/")
                out.parent.mkdir(parents=True, exist_ok=True)
                out.write_bytes(read_entry(bdt, entry))
                done += 1
                total += entry.padded
        print(f"{archive}: {done} files")
    print(f"{total / 1e6:.0f} MB in {UNPACKED}")


if __name__ == "__main__":
    main()

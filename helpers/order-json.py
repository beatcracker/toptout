#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.14,<3.15"
# dependencies = [
#   "jschon-sort==0.2.0",
#   "jschon==0.11.1",
# ]
# ///
"""Enforce JSON Schema property order in data files with jschon-sort."""

import argparse
import json
import sys
from pathlib import Path

import jschon
from jschon_tools._main import process_json_doc


def serialized(value, *, ignore_key_order=False):
    return json.dumps(
        value, ensure_ascii=False, separators=(",", ":"), sort_keys=ignore_key_order
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument(
        "--fix", action="store_true", help="Apply schema-defined property order"
    )
    mode.add_argument(
        "--check",
        action="store_true",
        help="Report misordered files without changing them",
    )
    args = parser.parse_args()

    root = Path(__file__).resolve().parent.parent
    schema = json.loads(
        (root / "schema" / "toptout.schema.json").read_text(encoding="utf-8")
    )
    files = sorted((root / "data").glob("*.json"))
    if not files:
        parser.error("No data/*.json files found")

    jschon.create_catalog("2020-12")
    offenders = []
    for source in files:
        before = json.loads(source.read_text(encoding="utf-8"))
        after = process_json_doc(doc_data=before, schema_data=schema, sort=True)
        if serialized(before, ignore_key_order=True) != serialized(
            after, ignore_key_order=True
        ):
            print(
                f"Sorting changed JSON content in data/{source.name}", file=sys.stderr
            )
            return 1

        if serialized(before) != serialized(after):
            offenders.append(source.name)
            if args.fix:
                source.write_text(json.dumps(after, indent=4) + "\n", encoding="utf-8")

    if offenders:
        verb = "Reordered" if args.fix else "Incorrect property order"
        for name in offenders:
            print(f"{verb}: data/{name}")
        print(
            f"{len(offenders)} of {len(files)} files {'reordered' if args.fix else 'need ordering'}"
        )
    else:
        print(f"All {len(files)} data files follow schema property order")
    return 1 if args.check and offenders else 0


if __name__ == "__main__":
    sys.exit(main())

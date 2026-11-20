"""Reconstruct the daily source coverage series from local Git objects."""
import argparse
import csv
import hashlib
import json
import subprocess
from bisect import bisect_right
from datetime import date, datetime, timedelta, timezone
from decimal import Decimal
from functools import lru_cache
from pathlib import Path
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

EXE_BYTES = 5_768_048
INDEX_BYTES = 2_997_258
BINARY = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
INDEX = "decomp/reference/native_ranges.json"
LEDGER = "recovery/accepted.json"
RECOVERED = "decomp/recovered/"
SOURCE_DATA = RECOVERED + "source-data.json"


def git(*args):
    return subprocess.check_output(["git", *args])


def git_json(commit, path, optional=False):
    result = subprocess.run(["git", "show", f"{commit}:{path}"], capture_output=True)
    if result.returncode:
        if optional and not git("ls-tree", commit, "--", path):
            return None
        raise RuntimeError(result.stderr.decode(errors="replace"))
    return json.loads(result.stdout)


def kyiv_day(timestamp):
    try:
        return timestamp.astimezone(ZoneInfo("Europe/Kyiv")).date()
    except ZoneInfoNotFoundError:
        # The reporting period is in 2026. Windows Python may lack IANA data.
        utc = timestamp.astimezone(timezone.utc)
        if utc.year != 2026:
            raise RuntimeError("Install tzdata for Europe/Kyiv dates outside 2026")
        summer_start = datetime(2026, 3, 29, 1, tzinfo=timezone.utc)
        summer_end = datetime(2026, 10, 25, 1, tzinfo=timezone.utc)
        hours = 3 if summer_start <= utc < summer_end else 2
        return timestamp.astimezone(timezone(timedelta(hours=hours))).date()


def day_commits(revision, end):
    days = {}
    for line in git("log", "--first-parent", "--reverse", "--format=%H %cI", revision).decode().splitlines():
        commit, timestamp = line.split()
        day = kyiv_day(datetime.fromisoformat(timestamp))
        if day <= end:
            days[day] = commit
    return days


def intervals_size(ranges, label):
    total = previous_end = 0
    for start, end in sorted(ranges):
        if not previous_end <= start < end:
            raise ValueError(f"Overlapping or empty {label} interval: {start:#x}–{end:#x}")
        total += end - start
        previous_end = end
    return total


def percent(count, total):
    if count is None:
        return ""
    return f"{Decimal(count) * 100 / total:.9f}"


class History:
    def __init__(self, revision):
        native = git_json(revision, INDEX)["ranges"]
        self.index = sorted((chunk["start"], chunk["end"])
                            for row in native.values() for chunk in row["chunks"])
        if intervals_size(self.index, "native index") != INDEX_BYTES:
            raise ValueError("Unexpected historical index size")
        self.index_ends = [end for _, end in self.index]
        self.parts = {}

    def indexed_size(self, start, end):
        size = 0
        first = bisect_right(self.index_ends, start)
        for index in range(first, len(self.index)):
            lo, hi = self.index[index]
            if lo >= end:
                break
            size += min(end, hi) - max(start, lo)
        return size

    def part(self, commit, ref):
        path, digest = ref["path"], ref["sha256"]
        key = path, digest
        if key not in self.parts:
            contents = git("show", f"{commit}:{RECOVERED}{path}")
            if hashlib.sha256(contents).hexdigest() != digest:
                raise ValueError(f"Manifest part hash mismatch: {commit}:{path}")
            part = json.loads(contents)
            if "functions" in part:
                part = {"functions": [{k: row[k] for k in ("va", "size", "file_offset", "origin")
                                       if k in row} for row in part["functions"]]}
            self.parts[key] = part
        return self.parts[key]

    def manifest(self, commit):
        bundle = git_json(commit, RECOVERED + "project-manifest.json", optional=True)
        if bundle is not None:
            if bundle["format"] != "cossacks-project-manifest-v1":
                raise ValueError("Unknown manifest bundle format")
            layers = [self.part(commit, ref) for ref in [bundle["pascal"], *bundle["pascal_layers"]]]
            return self.part(commit, bundle["base"]), layers, "split_manifest"
        for path in (RECOVERED + "project.json", "decomp/mixed/project.json"):
            project = git_json(commit, path, optional=True)
            if project is not None:
                return project, [project["pascal"], *project.get("pascal_layers", [])], path
        return None, [], "before_mixed_build"

    def snapshot(self, commit):
        project, layers, manifest_source = self.manifest(commit)
        ledger = git_json(commit, LEDGER, optional=True)
        installed = [row for layer in layers for row in layer["functions"]]
        accepted = {} if ledger is None else {row["va"]: row for row in ledger["functions"]}
        if ledger is not None:
            if ledger["binary_sha256"] != BINARY or ledger["denominator"]["indexed_bytes"] != INDEX_BYTES:
                raise ValueError(f"Unexpected ledger baseline: {commit}")
            if len(accepted) != len(ledger["functions"]):
                raise ValueError(f"Duplicate accepted VA: {commit}")
        if project is not None and (project["original_size"], project["original_sha256"]) != (EXE_BYTES, BINARY):
            raise ValueError(f"Unexpected manifest baseline: {commit}")

        code_intervals = []
        indexed_bytes = 0
        for row in installed:
            va, size, offset = row["va"], row["size"], row["file_offset"]
            if ledger is not None:
                proof = accepted.get(va)
                if proof is None:
                    if row.get("origin") != "stock_dcu":
                        raise ValueError(f"Uncredited installed interval at {va:#x}: {commit}")
                    continue
                if intervals_size(proof["ranges"], "accepted body") != size or (
                    proof["ranges"][0][0], proof["ranges"][-1][1]
                ) != (va, va + size):
                    raise ValueError(f"Accepted extent differs from manifest at {va:#x}: {commit}")
                indexed_bytes += intervals_size(proof["indexed_ranges"], "accepted indexed body")
            elif row.get("origin") != "stock_dcu":
                indexed_bytes += self.indexed_size(va, va + size)
            else:
                continue
            code_intervals.append((offset, offset + size))

        data_intervals = []
        source_data = git_json(commit, SOURCE_DATA, optional=True)
        if source_data is not None:
            if source_data["kind"] != "source-data-single-v1" or source_data["symbol"] != "EPSILON2":
                raise ValueError(f"Review new source-data schema at {commit}")
            offset = source_data["file_offset"]
            data_intervals.append((offset, offset + source_data["size"]))
        code_bytes = intervals_size(code_intervals, "file-backed code")
        data_bytes = intervals_size(data_intervals, "source data")
        total = intervals_size(code_intervals + data_intervals, "physical source")
        if any(end > EXE_BYTES for _, end in code_intervals + data_intervals):
            raise ValueError(f"Source outside EXE: {commit}")

        # The ledger total includes accepted experiments. The graph uses the installed subset.
        historical_bytes = ledger["source"]["indexed_bytes"] if ledger is not None else None
        return {
            "manifest_source": manifest_source,
            "code_bytes": code_bytes,
            "source_data_bytes": data_bytes,
            "installed_indexed_bytes": indexed_bytes,
            "installed_off_index_code_bytes": code_bytes - indexed_bytes,
            "source_bytes": total,
            "exe_bytes": EXE_BYTES,
            "source_percent": percent(total, EXE_BYTES),
            "historical_index_bytes": INDEX_BYTES,
            "installed_index_percent": percent(indexed_bytes, INDEX_BYTES),
            "installed_index_percent_of_exe": percent(indexed_bytes, EXE_BYTES),
            "ledger_indexed_bytes": historical_bytes,
            "ledger_index_percent": percent(historical_bytes, INDEX_BYTES),
            "ledger_index_percent_of_exe": percent(historical_bytes, EXE_BYTES),
        }


def daily_rows(revision, start, end):
    commits = day_commits(revision, end)
    if not commits:
        raise ValueError("No commits on or before the requested date")
    history = History(revision)
    day = min(commits)
    previous = 0
    while day <= end:
        if day in commits:
            commit = commits[day]
            snapshot = history.snapshot(commit)
        total = snapshot["source_bytes"]
        if day >= start:
            yield {
                "date": day.isoformat(),
                "snapshot_commit": commit,
                "snapshot_on_date": int(day in commits),
                **snapshot,
                "daily_delta_bytes": total - previous,
                "daily_delta_pp": percent(total - previous, EXE_BYTES),
            }
        previous = total
        day += timedelta(days=1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--ref", default="HEAD", help="Local revision to follow by first parents")
    parser.add_argument("--from", dest="start", type=date.fromisoformat, default=date(2026, 10, 3),
                        help="Inclusive YYYY-MM-DD in Kyiv (default: first verified Pascal proof)")
    parser.add_argument("--through", type=date.fromisoformat, required=True, help="Inclusive YYYY-MM-DD in Kyiv")
    parser.add_argument("--output", type=Path, default=Path(__file__).with_name("daily.csv"))
    args = parser.parse_args()
    if args.start > args.through:
        parser.error("--from must be on or before --through")
    rows = list(daily_rows(args.ref, args.start, args.through))
    with args.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    print(rows[-1]["date"], rows[-1]["source_bytes"], rows[-1]["source_percent"], f"({len(rows)} days)")


if __name__ == "__main__":
    main()

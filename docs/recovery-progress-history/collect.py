"""Reconstruct the daily source coverage series from local Git objects."""
import argparse
import csv
import hashlib
import importlib.util
import json
import subprocess
from bisect import bisect_right
from datetime import date, datetime, timedelta, timezone
from decimal import Decimal
from io import StringIO
from functools import lru_cache
from pathlib import Path
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

# Primary binary since 27 November 2026: the official DRM-free release (the Steam image without its SteamStub `.bind`
# section, decomp/experiments/drm-free-reference-20261127). Every day is recomputed against it (schema 3).
EXE_BYTES = 5_621_248
# The mixed manifest still builds the Steam image (5,768,048 bytes); the primary image is derived from it.
MANIFEST_BYTES = 5_768_048
INDEX_BYTES = 2_997_258
BINARY = "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"
INDEX = "decomp/reference/native_ranges.json"
LEDGER = "recovery/accepted.json"
RECOVERED = "decomp/recovered/"
SOURCE_DATA = RECOVERED + "source-data.json"
REPORT = "docs/recovery-progress-history/"
# Bump when the snapshot calculation or CSV columns change.
SNAPSHOT_SCHEMA = 3
FIRST_COLLECTOR = "d9559869f1eb304d71eff923431dd7ef76782aa2"
DAY_COLUMNS = {"date", "snapshot_commit", "snapshot_on_date", "daily_delta_bytes", "daily_delta_pp"}
COVERAGE_INPUTS = (
    INDEX, LEDGER, SOURCE_DATA, "decomp/mixed/project.json",
    RECOVERED + "project.json", RECOVERED + "project-manifest.json",
    RECOVERED + "project-manifest", "decomp/reference/first_match.json",
)


def git(*args):
    return subprocess.check_output(["git", *args])


def published_snapshots(revision, base_ref="refs/remotes/origin/main"):
    base = subprocess.run(["git", "rev-parse", "--verify", "--quiet", base_ref + "^{commit}"],
                          capture_output=True)
    if base.returncode:
        return {}
    base = base.stdout.decode().strip()
    if subprocess.run(["git", "merge-base", "--is-ancestor", base, revision]).returncode:
        return {}
    published = git("ls-tree", "--name-only", base, "--", REPORT + "daily.csv", REPORT + "collect.py")
    if len(published.splitlines()) != 2:
        return {}
    old_index, index, collector = git("rev-parse", f"{base}:{INDEX}", f"{revision}:{INDEX}",
                                      f"{base}:{REPORT}collect.py").decode().splitlines()
    if old_index != index:
        return {}
    if collector != FIRST_COLLECTOR or SNAPSHOT_SCHEMA != 1:
        source = git("show", collector)
        if f"SNAPSHOT_SCHEMA = {SNAPSHOT_SCHEMA}".encode() not in source.splitlines():
            return {}

    csv_text = git("show", f"{base}:{REPORT}daily.csv").decode("utf-8")
    snapshots = {}
    for row in csv.DictReader(StringIO(csv_text)):
        if None in row or None in row.values() or not DAY_COLUMNS <= row.keys():
            raise ValueError("Incomplete published daily coverage row")
        commit = row["snapshot_commit"]
        snapshot = {key: value for key, value in row.items() if key not in DAY_COLUMNS}
        for key in ("source_bytes", "exe_bytes"):
            snapshot[key] = int(snapshot[key])
        if snapshots.setdefault(commit, snapshot) != snapshot:
            raise ValueError(f"Conflicting published coverage for {commit}")
    return snapshots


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


def day_commits(revision):
    days = {}
    # Report-only commits must not change their own tracked CSV or SVG.
    log = git("log", "--first-parent", "--reverse", "--format=%H %cI", revision, "--", *COVERAGE_INPUTS)
    for line in log.decode().splitlines():
        commit, timestamp = line.split()
        days[kyiv_day(datetime.fromisoformat(timestamp))] = commit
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

    def storage_intervals(self, commit, project):
        """Run the physical inventory's ownership checks against this exact Git snapshot."""
        if not project or not project.get("chunks"):
            return []
        path = Path(__file__).resolve().parents[2] / "decomp/experiments/native-index-audit-20261116/physical/inventory.py"
        spec = importlib.util.spec_from_file_location("_coverage_inventory", path)
        inventory = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(inventory)
        @lru_cache(maxsize=256)
        def read(name):
            return git("show", f"{commit}:{name}")
        result = []
        image = None
        for _, adapter in inventory.storage_adapters(project, read):
            if image is None:
                manifest_path = path.parents[4] / "tools/project_manifest.py"
                manifest_spec = importlib.util.spec_from_file_location("_history_manifest", manifest_path)
                manifest = importlib.util.module_from_spec(manifest_spec)
                manifest_spec.loader.exec_module(manifest)
                project = manifest.load_git(path.parents[4], commit)
                image = read("decomp/recovered/build/cossacks.exe")
                if hashlib.sha256(image).hexdigest() != BINARY:
                    raise ValueError(f"Different native image at {commit}")
            for owner in adapter.owners(read, project, image):
                offset = owner["file_offset"]
                result.append((offset, offset + owner["size"]))
        return result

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
        if project is not None and (project["original_size"], project["original_sha256"]) != (MANIFEST_BYTES, BINARY):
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

        data_intervals = self.storage_intervals(commit, project)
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


def daily_rows(revision, commits, start, end, snapshots):
    history = None
    day = min(start, min(commits))
    commit = git("rev-list", "--first-parent", "--max-parents=0", revision).decode().strip()
    previous = 0
    while day <= end:
        commit = commits.get(day, commit)
        if commit not in snapshots:
            if history is None:
                history = History(revision)
            snapshots[commit] = history.snapshot(commit)
        snapshot = snapshots[commit]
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
    parser.add_argument("--through", type=date.fromisoformat, help="Inclusive YYYY-MM-DD in Kyiv")
    parser.add_argument("--coverage-map", type=Path, help="Require agreement with this freshly generated summary.json")
    parser.add_argument("--output", type=Path, default=Path(__file__).with_name("daily.csv"))
    parser.add_argument("--accepted-base", default="refs/remotes/origin/main",
                        help="Accepted Git revision containing previously checked history")
    parser.add_argument("--rebuild", action="store_true", help="Recompute every snapshot from Git")
    args = parser.parse_args()
    revision = git("rev-parse", "--verify", args.ref + "^{commit}").decode().strip()
    commits = day_commits(revision)
    if not commits:
        parser.error("No coverage inputs in the selected Git history")
    end = args.through or max(commits)
    if args.start > end:
        parser.error("--from must be on or before --through")
    snapshots = {} if args.rebuild else published_snapshots(revision, args.accepted_base)
    rows = list(daily_rows(revision, commits, args.start, end, snapshots))
    if args.coverage_map:
        report = json.loads(args.coverage_map.read_bytes())
        last = rows[-1]
        revision = git("rev-parse", "--short=12", revision).decode().strip()
        ledger = git("show", f"{last['snapshot_commit']}:{LEDGER}")
        if (report["revision"], report["file"], report["source"], report["ledger_sha256"]) != (
            revision, last["exe_bytes"], last["source_bytes"], hashlib.sha256(ledger).hexdigest()
        ):
            raise ValueError("Daily history differs from the fresh coverage map. Check the committed coverage inputs.")
    with args.output.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(rows)
    print(rows[-1]["date"], rows[-1]["source_bytes"], rows[-1]["source_percent"], f"({len(rows)} days)")


if __name__ == "__main__":
    main()

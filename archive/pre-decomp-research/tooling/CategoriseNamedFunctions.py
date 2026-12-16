# -*- coding: utf-8 -*-
# Build a two-level categorisation of all named Ghidra functions:
#   (top_bucket, sub_bucket) <- derived from name structure.
#
# Strategy:
#   1. Strip leading verb (Get/Set/Is/Has/Add/Delete/Create/...) until
#      the rest starts with a topic word.
#   2. First topic word == top_bucket (game/player/gui/lan/...).
#   3. Second topic word == sub_bucket IF top_bucket has > MAX_BUCKET
#      members. Otherwise sub_bucket == ''.
#   4. RTL helpers (_System_*, _Unit*) -> _rtl/.
#   5. Engine internals we explicitly named (GetDMScriptRoot,
#      GetPlayersCollection) -> _engine/.
#   6. WinAPI / Delphi imports / system.* -> _system_imports/.
#
# Output: derived/function_categories.json
#   { "functions": [{name, addr, top, sub, rel_path}], "stats": {...} }
#
# @category Cossacks
# @runtime Jython

import json
import os
import re

RESEARCH_ROOT = os.environ.get(
    "COSSACKS_RESEARCH_ROOT",
    os.path.dirname(os.path.dirname(os.path.abspath(sourceFile.getAbsolutePath())))
    if "sourceFile" in globals()
    else os.getcwd(),
)
OUT_PATH = os.path.join(RESEARCH_ROOT, "derived", "function_categories.json")
NAMED_PATH = os.path.join(RESEARCH_ROOT, "derived", "named_functions.json")
SIGS_PATH = os.environ.get(
    "COSSACKS_SIGS_JSON",
    os.path.join(RESEARCH_ROOT, "derived", "dws_native_signatures.json"),
)

# Stripping these from the front yields the "topic" of the name.
VERBS = (
    "Get", "Set", "Is", "Has", "Add", "Delete", "Create", "Clear",
    "Process", "Query", "Update", "Format", "Stop", "Start",
    "Begin", "End", "My", "On", "Do", "Make", "Free", "Release",
    "Cast", "Reset", "Save", "Load", "Open", "Close", "Find",
    "Move", "Lock", "Unlock", "Read", "Write", "Switch", "Send",
    "Recv", "Apply", "Render", "Build", "Spawn",
)

MAX_BUCKET = 80     # If top-bucket > this, split by 2nd token.
MAX_SUB_BUCKET = 200   # If top/sub still > this, split by 3rd token.
SMALL_THRESHOLD = 8

# Names we want in dedicated folders regardless of pattern.
ENGINE_NAMES = {
    "GetDMScriptRoot", "GetPlayersCollection",
}


def split_camel(s):
    """'GameObjectByIndexSwitchToState' -> ['Game','Object','By','Index','Switch','To','State']."""
    return re.findall(r"[A-Z]+(?=[A-Z][a-z])|[A-Z][a-z]+|[A-Z]+", s)


def topic_words(name):
    """Strip leading verbs (recursively), return remaining tokens."""
    tokens = split_camel(name)
    while tokens and tokens[0] in VERBS:
        tokens = tokens[1:]
    return tokens


def slugify(token):
    """CamelCase token -> snake_case slug."""
    if not token:
        return ""
    return token.lower()


def main():
    sigs = json.load(open(SIGS_PATH, "rb"))["signatures"] if False else \
        json.loads(open(SIGS_PATH, "rb").read().decode("utf-8"))["signatures"]
    dws_names = {s["name"] for s in sigs}

    named = json.loads(open(NAMED_PATH, "rb").read().decode("utf-8"))
    funcs = named["functions"]

    # First pass: compute topic tokens for each function
    func_meta = []   # list of (f, top, sub, sub2, tokens)
    top_counts = {}
    for f in funcs:
        name = f["name"]

        # Special buckets first
        if name in ENGINE_NAMES:
            func_meta.append((f, "_engine", "", "", []))
            continue
        if name.startswith("_System_"):
            func_meta.append((f, "_rtl", "system", "", []))
            continue
        if name.startswith("_Unit") or name.startswith("Unit"):
            func_meta.append((f, "_rtl", "delphi_units", "", []))
            continue
        # Non-DWS named — most are RTL/Delphi/WinAPI imports
        if name not in dws_names:
            if "." in name:
                # Borland MAP format: "system.kernel32.CloseHandle" or "_Unit87.TClass.Method"
                parts = name.split(".")
                # parts[0] is the unit/system grouping, e.g. 'Windows', 'Classes', 'system'
                if parts[0].startswith("_Unit"):
                    func_meta.append((f, "_rtl", "delphi_units", "", []))
                else:
                    sub = parts[0].lower().replace("_", "")
                    func_meta.append((f, "_rtl", sub, "", []))
                continue
            # Other auto-named — almost always WinAPI thunks (6-byte stubs).
            # Send them to _imports/winapi/ in one bucket; they're rarely interesting.
            func_meta.append((f, "_imports", "winapi", "", []))
            continue

        tokens = topic_words(name)
        if not tokens:
            top = "_misc"
            func_meta.append((f, top, "", "", tokens))
        else:
            top = slugify(tokens[0])
            func_meta.append((f, top, "", "", tokens))
            top_counts[top] = top_counts.get(top, 0) + 1

    # Decide which top-buckets to split by 2nd token
    split_top = {t for t, n in top_counts.items() if n > MAX_BUCKET}

    # Second pass: assign sub-bucket
    sub_counts = {}
    for i, (f, top, _, _, tokens) in enumerate(func_meta):
        if top in ("_engine", "_rtl", "_other") or not isinstance(tokens, list):
            continue
        if top in split_top and len(tokens) >= 2:
            sub = slugify(tokens[1])
            func_meta[i] = (f, top, sub, "", tokens)
            sub_counts[(top, sub)] = sub_counts.get((top, sub), 0) + 1

    # Decide which top/sub to split further by 3rd token
    split_sub = {(t, s) for (t, s), n in sub_counts.items() if n > MAX_SUB_BUCKET}

    # Third pass: assign sub2
    for i, (f, top, sub, _, tokens) in enumerate(func_meta):
        if (top, sub) in split_sub and len(tokens) >= 3:
            sub2 = slugify(tokens[2])
            func_meta[i] = (f, top, sub, sub2, tokens)

    # Build rel_dir for each function
    result = []
    cat_counts = {}
    for f, top, sub, sub2, tokens in func_meta:
        parts = [top]
        if sub:
            parts.append(sub)
        if sub2:
            parts.append(sub2)
        rel_dir = "/".join(parts)
        cat_counts[rel_dir] = cat_counts.get(rel_dir, 0) + 1
        result.append({
            "name": f["name"],
            "addr": f["addr"],
            "top": top,
            "sub": sub,
            "sub2": sub2,
            "rel_dir": rel_dir,
            "body_size": f.get("body_size", 0),
        })

    # Fourth pass: collapse small leaf buckets into parent/_misc
    # (including top-level: bare topic with <THRESHOLD funcs goes to _misc/<topic>)
    while True:
        small = [k for k, n in cat_counts.items() if n < SMALL_THRESHOLD]
        # Don't collapse our explicit special buckets
        small = [k for k in small if not k.startswith("_engine") and not k.startswith("_rtl") and not k.startswith("_imports")]
        if not small:
            break
        cat_counts_v = {}
        changed = False
        for r in result:
            if r["rel_dir"] in small:
                parts = r["rel_dir"].split("/")
                if len(parts) >= 2:
                    # bubble up to parent + _misc
                    r["rel_dir"] = "/".join(parts[:-1]) + "/_misc"
                else:
                    # top-level small -> _misc/<topic>
                    r["rel_dir"] = "_misc/" + parts[0]
                changed = True
            cat_counts_v[r["rel_dir"]] = cat_counts_v.get(r["rel_dir"], 0) + 1
        if not changed:
            break
        cat_counts = cat_counts_v

    summary = {
        "total_named": len(result),
        "total_buckets": len(cat_counts),
        "buckets_oversize": [k for k, n in cat_counts.items() if n > 120],
        "stats_by_bucket": dict(sorted(cat_counts.items(), key=lambda kv: -kv[1])),
        "functions": result,
    }

    with open(OUT_PATH, "wb") as fp:
        fp.write(json.dumps(summary, indent=2).encode("utf-8"))

    # Print preview
    print("Total named: {}".format(len(result)))
    print("Total buckets: {}".format(len(cat_counts)))
    print()
    print("=== Top 30 buckets ===")
    for k, n in list(summary["stats_by_bucket"].items())[:30]:
        print("  {:50s} {}".format(k, n))
    if summary["buckets_oversize"]:
        print()
        print("Buckets still oversize (> 120) — consider deeper split:")
        for k in summary["buckets_oversize"]:
            print("  {}".format(k))


main()

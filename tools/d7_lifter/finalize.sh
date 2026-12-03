#!/bin/bash
# Claim, build, freeze, verify, ledger, preflight and local commit of a round packed by pack.py.
# usage: ACTOR=name tools/d7_lifter/finalize.sh ROUND FINAL_JSON "claim task" "commit message"
# Env: OWNERSHIP (ownership note for ranges outside the fixed index), DATE (default 20261123), STATE (claim records, default .local/d7-lift), JOURNAL (optional file),
#      WARM=1 (background checkpoint warm-up after the commit; RUNNER picks the batch runner).
# This commits locally only; publication to main goes through the guarded checkpoint (CONTRIBUTING.md).
set -eo pipefail
cd "$(dirname "$0")/../.."
: "${ACTOR:?set ACTOR to your shared-claim actor name}"
R=$1; F=$2; TASK=$3; MSG=$4; DATE=${DATE:-20261123}; STATE=${STATE:-.local/d7-lift}; mkdir -p "$STATE"
export PATH="$PWD/.local/recovery310/Scripts:$PATH"
V=$PWD/.local/recovery-venv/Scripts/python.exe
python tools/d7_lifter/check_frozen.py >/dev/null || { echo "a frozen round input changed: restore it (corrections go to a later README)" >&2; exit 1; }
E=decomp/experiments/game-template-bodies-$R-$DATE
ARGS=$(python -c "
import json, os, sys
idx=json.load(open('decomp/reference/native_ranges.json'))['ranges']
acc={f['va']:f for f in json.load(open('recovery/accepted.json'))['functions']}
sys.path.insert(0,'decomp/toolchain/c3')
import d7_index_split as S
out=[]
for g in {x['va']:x for f in r'$F'.split(',') for x in json.load(open(f))}.values():
    lo,hi=g['va'],g['va']+g['size']
    inner=sorted(r for f2 in acc.values() if f2['va']!=lo for r in f2['ranges'] if lo<r[0] and r[1]<=hi) if os.path.exists('$E/absorbs.json') else []
    if inner:
        # source absorption v1 (wave 13): the absorbed accepted intervals stay their entries' until the ledger folds them;
        # only the bytes of the row around them are claimed
        cur=lo
        for a_,b_ in inner+[[hi,hi]]:
            if a_>cur: out.append('--range %X:%X'%(cur,a_))
            cur=max(cur,b_)
        continue
    a=acc.get(lo)
    if a and len(a['ranges'])==1 and a['ranges'][0][0]==lo and lo<a['ranges'][0][1]<hi:
        # source extension v1 (RULES4): the accepted interval stays its entry's; only the new bytes are claimed
        out.append('--range %X:%X'%(a['ranges'][0][1],hi)); continue
    try: kinds=S.classify({'ranges':idx},lo,g['size'])
    except S.SplitRefused: kinds={}
    if 'split' in kinds.values():
        # index-split-v1 (RULES4): the row's extent as a range; the split entries' other chunks stay claimable
        out.append('--range %X:%X'%(lo,hi)); continue
    out.append('--va 0x%X'%g['va'] if str(g['va']) in idx else '--range %X:%X'%(g['va'],g['va']+g['size']))
    # index-merge-v1: fixed-index entries wholly inside the row are claimed with it (pack.py lists them as merges)
    lo,hi=g['va'],g['va']+g['size']
    out+=['--va 0x%X'%int(k) for k,r in idx.items() if int(k)!=lo and all(lo<=c['start'] and c['end']<=hi for c in r['chunks'])]
    if str(g['va']) in idx:
        # bytes of the row that its index entry leaves out: finally handlers between chunks, or a tail
        cur=g['va']
        for c in idx[str(g['va'])]['chunks']+[dict(start=g['va']+g['size'],end=g['va']+g['size'])]:
            if c['start']>cur: out.append('--range %X:%X'%(cur,c['start']))
            cur=max(cur,c['end'])
own=os.environ.get('OWNERSHIP') or 'Compiler-generated unit routines outside the fixed index (IDR names; working-index VMT-slot candidates with a validated VMT entry and closed CFG) and exception handlers outside their index entry; extent fixed by the exact compiled body to its terminal ret'
if any(o.startswith('--range') for o in out): out+=['--ownership','\"'+own+'\"']
print(' '.join(out))")
if ! python -c "import json,sys;d=json.load(open('$STATE/claim-$R.json'));sys.exit(d.get('status')!='active')" 2>/dev/null; then
  eval python tools/recovery.py claim --actor \"$ACTOR\" --task \"$TASK\" $ARGS > $STATE/claim-$R.json 2>&1
fi
python -c "import json;d=json.load(open('$STATE/claim-$R.json'));assert d.get('status')=='active',d;print('claim',d['id'],len(d['targets']))" || { echo "claim refused: nothing built or committed" >&2; exit 1; }
$V $E/build.py | tail -1
$V $E/verify.py --freeze | tail -1
$V $E/verify.py | tail -1
python tools/d7_lifter/audit_inputs.py game-template-bodies-$R-$DATE | tail -1  # the checkpoint builder must classify the new layer (see audit_inputs.py)
python tools/d7_lifter/check_frozen.py | tail -1  # pins must match the files as committed (LF), and no frozen round edited
python tools/project_manifest.py pack >/dev/null
python tools/project_manifest.py check | tail -1
python tools/recovery.py ledger --experiment $E/proof.json --experiment-verifier $E/proof.json=$E/verify.py | grep -E "unique_bodies|full_proved"
python decomp/experiments/native-index-integration-20261203/generate.py | tail -1 | cut -c1-40  # v3 (owner Q-DATA8-1, wave 13): SHA-pinned v2 + recorded source-revision label swap of an audited row
timeout 900 python tools/recovery.py preflight | grep -E '"passed"'
git add $E decomp/recovered/pascal-game-template-bodies-$R-$DATE decomp/recovered/project-manifest decomp/recovered/project-manifest.json decomp/reference/native_index_recovery_overlay_v2.json recovery/accepted.json
git commit -q -m "$MSG"
git log --oneline -1 | cat
# WARM=1: warm the checkpoint cache for this commit in the background (new layers compile now,
# not while the publication window is held). Log: .local/checkpoint-prepare/warm-<commit>.log
if [ "$WARM" = 1 ]; then
  H=$(git rev-parse HEAD); mkdir -p .local/checkpoint-prepare
  nohup python tools/checkpoint_prepare.py --runner ${RUNNER:-decomp/experiments/checkpoint-speed-2-20261124/runner.py}     --warm-only --fast-build > .local/checkpoint-prepare/warm-$H.log 2>&1 &
  echo "background warm-up started for ${H:0:12}"
fi
[ -n "$JOURNAL" ] && echo "- $(date +%H:%M) Round $R committed ($(git log -1 --format=%h)); claim in $STATE/claim-$R.json" >> "$JOURNAL"
true

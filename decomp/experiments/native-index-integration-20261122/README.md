# Accepted-owner catalog overlay, version 2

The 20261116 generator overlays newly accepted owners on the frozen discovery
catalog and requires every audited historical ledger entry to stay identical.
Installing an already accepted body adds proof sources to such an entry: the
installed layer (`recovered/project.json:setN`) and, when registered, its new
experiment report. VA, ranges and indexed ranges do not change, and no credit is
added. The first case is the 80 October pilot bodies
([pilot-bodies-20261122](../pilot-bodies-20261122/README.md)).

`generate.py` loads the unchanged historical generator and treats such entries as
their audited versions. It accepts nothing else: a dropped source, a changed
interval, any other label, or a report that was already audited or lacks its own
verifier remains a historical change and is refused. Catalog rows are therefore
reproduced exactly; only the overlay's input hashes and summary
(`reused_historical_owners`, `generator_version`) change.

    python decomp/experiments/native-index-integration-20261122/generate.py          # write the growth overlay
    python decomp/experiments/native-index-integration-20261122/generate.py --check  # compare effective catalog
    python decomp/experiments/native-index-integration-20261122/test_generate.py

`catalog.py` is the checkpoint wrapper; the
[pilot publication runner](../pilot-publication-20261122/runner.py) installs it
in place of the SysUtils transition wrapper and adds the tests to the
checkpoint suites. The historical catalog and the 20261116 generator stay unchanged.

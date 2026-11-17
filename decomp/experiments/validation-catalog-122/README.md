# Catalog122: derived discovery metadata

This version preserves Manifest121's expanded-project comparison, accepted-owner
ledger, immutable historical inputs, isolated fresh Pascal/MAP/CFG proofs and
authenticated canonical-cache95 whole-image checkpoint. Its sole additional
metadata exception is `decomp/reference/native_index_v2.json`.

Before and after execution, the catalog must equal the exact output of the
unchanged native-index-integration-20261116 generator. That generator reproduces
its pinned historical audit before overlaying append-only, disjoint ledger
owners. A changed catalog pinned by any historical inputs-sha256 inventory is
refused: affected proofs require re-attestation. Historical generator changes
are refused. The catalog adds zero source credit.

Policy80, Fast119, Manifest121 and all source/ABI/relocation/replay checkers remain
unchanged. The new route includes the prior tooling tests and five focused
catalog refusal/acceptance tests. Runtime and source-edit behavior are separate
obligations and are not certified by a byte-exact checkpoint.

The initial local snapshot 97f528b84 also contains 54 auxiliary diagnostic files
in locations disallowed by the old addition policy. They are preserved in place,
without source credit. `inherited-additions.json` records their exact Git blobs;
the inventory SHA256 is fixed in this route. Every entry must be absent from the
remote base and byte-identical in current HEAD. This admits no edit to an old
input and no future unlisted addition. Three further focused tests enforce these
constraints. The ordinary audit also protects these files during execution.

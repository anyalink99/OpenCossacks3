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

The initial local snapshot 97f528b84 also contains 55 auxiliary diagnostic files
in locations disallowed by the old addition policy. They are preserved in place,
without source credit. `inherited-additions.json` records their exact Git blobs;
the inventory SHA256 is fixed in this route. Every entry must be absent from the
remote base and byte-identical in current HEAD. This admits no edit to an old
input and no future unlisted addition. Three further focused tests enforce these
constraints. The ordinary audit also protects these files during execution.

DCC fails with access violation 0xC0000005 for the long class/program staging
paths in isolated checkouts. Relative search paths alone did not resolve it.
Short owned junctions for the identical cwd and search directories did; the full
unchanged constructor verifier then passed. Compiler authentication precedes this
transport. Directory identities, order and duplicates are checked; all compiler
switches and the unchanged compiler/profile remain intact. Junctions live in a
fresh owned .local directory of the shared Git workspace and only the junctions
are removed after compilation. Both targets and alias locations are bounded to
that workspace. Every invocation records the original/transported arguments and
cwd in owned .local evidence. Nine focused path tests accompany the transport.
The original user roadmap path is restored verbatim from the initial snapshot
and included in the fixed inherited-addition inventory.

Canonical-cache95 compiles in a marked sibling workspace, rather than inside
the detached validation checkout. The directory boundary is the common owned
Git workspace for both inputs and aliases; targets outside it are refused.
The canonical builder independently authenticates the complete copied input set.

The transport helper SHA256 is added to the canonical cache implementation
inventory without replacing any historical entry. A helper change invalidates
that cache context; the unchanged cache still authenticates all other inputs.

Project-root junctions preserve the complete relative source hierarchy. Flat
per-directory aliases were refused after reproducing a GLScene uses-in failure;
the corrected topology compiled the unchanged historical probe successfully.
A regression test checks the exact ../../scene/variant/GLObjects.pas pattern.

# Template round 350: wave12 ordinary__dcu-addref (delphi71)

Routines proved by wave 8-10 workers (IDXA, IDXC): stock Delphi text copied verbatim (Delphi 7.1 update sources for
units the update changed, with the 7.1 compiler set of tools/d7_lifter/toolchain71.py).

00420784 `TCustomVariantType._AddRef` (Variants, 10 B, `Result := -1`) replaces the last row of the stock DCU layer
pascal-stock-rtl at its identical interval. This is a stock DCU retirement as in rounds 301-306
(tools/recovery_dcu_retirement_v2.exchange: same VA, size, file offset, native hash and routine, link proof replaying
to that hash). It is packed by tools/d7_lifter/pack_v2.py (owner decision 2026-12-03, Q2): pack.py v1 refuses a
retirement that empties a stock layer. The emptied pascal-stock-rtl layer keeps its manifest slot without rows; every
other field is unchanged. Layer positions are referenced by the ledger's set<N> labels, the manifest part names and
the revision history. verify.py checks the emptied slot at install and in check mode. After this round no
stock-DCU-linked bytes remain in the image. Retired DCU rows earned no credit; this body is ordinary new Pascal.
variants-dcu-slots-20261122 kept this slot as zero-credit DCU because its carrier's shared declaration checker refuses
constant-result bodies. That frozen experiment is unchanged. The body here is the verbatim RTL routine, proved like
its sibling `_Release` 00420790 (round 151).

`build.py` is round 246's with the 7.1 compiler set. Every body is compiled fresh and
proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.

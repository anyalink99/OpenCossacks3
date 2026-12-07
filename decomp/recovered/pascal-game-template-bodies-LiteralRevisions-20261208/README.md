# Template bodies: literal revisions of LoadResourceModule (0x4071B0) and XCliff 0x8509EC

Source revision layer (wave 14 POOL17). GB004071B0.pas is round 83's source with `''` passed to RegQueryValueEx
(System.pas: `RegQueryValueEx(Key, '', nil, nil, ...)`) in place of the `@dep_00407430` stand-in; GB008509EC.pas is
round 115's source with the literal `'Count'` in `dep_008FA8C4[J] + 'Count'` in place of the typed constant
`dep_0085106C`. Everything else is the accepted text. Proof: decomp/experiments/game-template-bodies-LiteralRevisions-20261208.

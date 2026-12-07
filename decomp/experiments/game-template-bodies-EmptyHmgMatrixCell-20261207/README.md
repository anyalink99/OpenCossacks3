# Source revision: a dynamic uniform constructor copying EmptyHmgMatrix through its import cell

No byte credit. The accepted row 0x858AF0 (round 82, 59 B, `GB00858AF0.TX.Create`, IDR
`XLightShader.TXDynamicUniform.Create`) moves into the revision layer
[pascal-game-template-bodies-EmptyHmgMatrixCell-20261207](../../recovered/pascal-game-template-bodies-EmptyHmgMatrixCell-20261207/README.md).
The round modelled the linker's import cell 0x8FCCEC as a pointer variable of its own unit; the revision declares the
pointee, GLScene's typed constant EmptyHmgMatrix (THomogeneousMatrix, zero; the owned object 0x8F4B84), in the
companion unit and assigns it directly, so the compiled import cell points to a public DATA object of that name and
the native cell can be paired by the IG25 owned-pointee rule. Builder and verifier: the SignIndices revision's with
COUNT/BYTES 1/59. Wave 14 DATA14W. Behavior and source-edit tests: pending.

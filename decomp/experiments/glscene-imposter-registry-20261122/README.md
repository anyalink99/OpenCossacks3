# GLScene Imposter Factories, Registry, and Fill Ratio

This batch installs 124 indexed Pascal bytes. The two `CreateNewImposter` factories occupy `[0055DF54,0055DF63)` and `[0055F288,0055F297)`. `UnregisterImposter` occupies `[0055E3B4,0055E3CD)`, and `TextureFillRatio` occupies `[0055FF18,0055FF5D)`.

The factories are preserved from GLScene. VMT slots, metaclass relocations, and constructor ABI confirm native class selection and owner forwarding. Registry fields are confirmed by the native constructor and destructor. For `TextureFillRatio`, the borrowed class reads verified `Coronas` and `SampleSize` fields and calls the proven size computation; the native caller confirms the `Single` return via x87.

To repeat verification, run `python decomp/experiments/glscene-imposter-registry-20261122/verify.py`. Fresh compilation, MAP, full CFG, ABI, relocations, and exact replay are verified. Full checkpoint, source-edit check, and behavioral verification remain open; the latter requires creating both impostor types, removing from the registry, and checking the fill ratio.

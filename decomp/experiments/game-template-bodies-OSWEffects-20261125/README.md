# OSW effect collections

The twelve routines find or create animated sprites, sprites, atmosphere, trails, fountains and fire effects. A lookup with an empty name uses the effect class. A named lookup compares both name and class, then performs the Delphi checked class cast. Find reads the owning scene object's effects collection and returns nil when no match exists. Ensure constructs the corresponding native effect in the supplied collection and calls its virtual name setter for a named insertion. Ownership stays with the game collection. These borrowed declarations expose no owning allocation API beyond the native effect constructors.

Native class identities come from each VMT self pointer and its class-name ShortString. The verifier reads all six names from the game and checks the exact compiled VMT references before replaying the callers. Collection access, constructors and the virtual name setter remain native boundaries.

Run `python decomp/experiments/game-template-bodies-OSWEffects-20261125/verify.py` to rebuild and check the twelve Pascal/MAP/CFG bodies. To change when an effect is created, edit OSWEffectCollections.pas and follow the source-edit full build in CONTRIBUTING.md. Creation, repeated named lookups and rendering the six effects remain pending runtime checks.

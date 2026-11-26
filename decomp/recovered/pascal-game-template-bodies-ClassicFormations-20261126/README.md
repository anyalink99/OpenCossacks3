# Classic formation update methods

The two VMT slot implementations update classic formation positions for the attack and defence classes. Both derive a direction from the formation fields, collect candidate vectors and compare distances before dispatching the chosen pair back to the game. The respective class slots and the complete reachable CFG establish ownership. The left-flank method in template round 78 supplies the existing borrowed vector and receiver layout.

The vector and receiver views are borrowed. The native placement, distance, rotation, status, and finalization helpers keep their original ABI and receive no source credit here. Edit the two Pascal update methods for the respective formation. Run build.py and verify.py for byte-preserving edits, then follow CONTRIBUTING.md for a whole-image rebuild. Full edited-image and game behavior checks are pending.

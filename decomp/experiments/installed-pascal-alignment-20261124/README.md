# Delphi 7 procedure alignment

10,658 gaps totaling 21,264 bytes fall strictly between complete accepted Delphi procedure extents. The producer computes each gap from the left function's declared end, a four-byte boundary and an independently accepted right function. Selected adjacent procedures have a MAP symbol or a named compiled link proof. Gaps bordering generated primitive templates were omitted.

verify.py rebuilds AlignmentFixture.dpr, reads the fresh exports and detailed MAP, decodes each small fixture function to its return, and checks all three Delphi padding patterns. The game-side verifier validates accepted extents and physical placement, inverts every selected gap, and replays the layout to restore the entire original image. These bytes belong to compiler layout.

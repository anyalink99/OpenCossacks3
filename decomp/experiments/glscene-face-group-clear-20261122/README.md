# GLScene face-group connectivity clearing

The [GLBaseMeshSilhouette Pascal unit](../../recovered/pascal-fast-script-98ac/GLBaseMeshSilhouette.pas) supplies `TFaceGroupConnectivity.Clear`. Its VMT slot and closed CFG establish all 67 bytes outside the historical index. The method clears an owned vertex list in place. A borrowed vertex list is detached during the inherited clear and reacquired from the mesh when present. The original typed list and mesh references retain their existing image bindings.

The [proof](proof.json) records the detailed MAP, complete CFG, independently bound native calls, and exact replay. It also reproduces the entire accepted inherited `TConnectivity.Clear` and verifies each typed list call against the admitted list contract.

Run `verify.py` under the active batch claim to reproduce the Delphi compilation and proof. For a source-edit check, change cleanup behavior in the installed Pascal routine in a separate working clone, update the applicable layer proof, [build the mixed EXE](../../recovered/README.md), then exercise both owned and borrowed vertex paths using an owned asset snapshot and process. Source-edit and runtime stages are pending.

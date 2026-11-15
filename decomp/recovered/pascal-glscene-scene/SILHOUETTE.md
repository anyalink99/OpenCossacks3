# Scene silhouette bounds and model-view stack

The selected original GLScene methods compute the default bound vector and
construct its viewer-oriented silhouette through the native vertex and
index list APIs. The silhouette object is allocated through the original
native class and retains the original ownership. Scene object parameters are
borrowed views of the existing native method ABI.

The model-view pop method reads the last existing 64-byte matrix from the
native stack, updates the native current matrix and shortens the original
managed array. The array and render buffer remain owned by the engine. The
supported call requires a nonempty stack.

Edit the selected Pascal methods in 1000714-GLScene/GLScene.pas. Reproduce
their original link proof with decomp/experiments/fast-script-98ae/verify.py
through shared claim/run. For a deliberate change, use the mixed build from
CONTRIBUTING.md and test the silhouette or stack behavior in an owned
renderer fixture. Those edited and runtime checks are pending.

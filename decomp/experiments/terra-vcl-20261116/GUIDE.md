# Forms hint activation guide

`TApplication.ActivateHint` and `HintMouseMessage` use the original Forms declarations and GUI ownership. Native data, windows, resources, callbacks, initialization and retained calls remain native. No object ownership is transferred by this layer. The source comes from `pascal-vcl-142`; edits must preserve ABI and fixed body constraints.

Fresh proof: `python decomp/experiments/terra-vcl-20261116/verify.py` under a current VA claim. For an edit, copy the recovered project, modify the corresponding source, run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`, and exercise the hint scenario using owned assets, process and window. Source-edit and runtime stages are pending; image equality is checked at the combined publication checkpoint.

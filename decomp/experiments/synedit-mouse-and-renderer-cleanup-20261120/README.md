# SynEdit mouse and renderer cleanup

The editable methods cover mouse-cursor callbacks, the nested image-list
lookup, and font and bitmap cleanup. Paired VMT entries and actual caller
instructions establish native ownership. The verifier checks the TScreen,
font manager, and bitmap-list references and full linked byte replay.

Screen and native GDI object state retain their existing owners. Source-edit
and runtime behavior tests remain pending.

# VCL Graphics resource destruction

The paired VMTs establish the original font, pen and brush destructor
owners. Their retained cache pointers are checked against the typed Graphics
initializer and exact constructor order. The verifier also checks the module
instance getter and inherited action-link setter, then replays each complete
body against the baseline.

The Graphics manager initialization and underlying GDI objects remain
native-owned. Source-edit and runtime behavior tests remain pending.

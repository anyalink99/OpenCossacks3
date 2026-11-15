# Lens137: original gradient initialization and ring rendering

Two original Pascal method bodies /677 indexed bytes. GLLensFlare.RenderRing
uses a borrowed prefix whose published field offsets and dynamic-array schemas
are independently checked against native RTTI. The16-byte gap belongs to the
native base object; its contents are unknown. The carrier LensFlare class covers
260 bytes, native allocation is296 bytes: do not allocate, copy or free native
objects using this carrier type. LensFlare.Create/Destroy are not installed.
The gradient class is32 bytes in both images; its original constructor uses the
retained native class allocator and the already accepted color initializer.

Rendering borrows the existing OpenGL context, color objects and sine/cosine
tables. OpenGL32 calls retain independently named DLL thunks. The original
algorithm and reference-count/lifetime boundaries are unchanged. Original
GLScene2004 copyright/provenance are preserved; only the explicit borrowed gap
is added to the uninstalled carrier class declaration. No class metadata, data,
padding or dependency code earns source credit.

Reproduce with python tools/recovery.py run --claim CLAIM -- python
decomp/experiments/fast-lens-137/verify.py, then the full recovered build route
in CONTRIBUTING.md. Editing ring geometry/color sequencing requires an owned
OpenGL render fixture and buffer-lifetime exercise; edit/runtime behavior remains
pending. Native initialization of the borrowed arrays and full scene ownership
are still dependencies, so this is not a standalone renderer.

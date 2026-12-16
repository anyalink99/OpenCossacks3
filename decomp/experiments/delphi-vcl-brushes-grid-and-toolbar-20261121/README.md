# VCL Resource Assignment and Window Methods

Seven bodies from the [VCL142 carrier](../../recovered/pascal-vcl-142) recover font, pen, brush, and grid-row assignments, window handling and toolbar button wrapping, and the MDI client window procedure. Evidence anchors resource-manager allocation in the `Graphics` initializer, the types of passed objects, and the call to the nested `Default` procedure from an already accepted range.

`python decomp/experiments/delphi-vcl-brushes-grid-and-toolbar-20261121/verify.py` rebuilds the harness and reproduces 2,456 bytes. End-to-end edit verification through the full EXE and in-game behavior remain open stages.

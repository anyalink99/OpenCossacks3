# VCL drag window search

The pinned VCL source supplies the parent-window traversal used by drag and
drop. The verifier binds the actual WindowFromPoint and GetParent imports
and the retained native IsDelphiHandle routine. It verifies the full Pascal
body, MAP ownership, closed CFG, relocation targets and exact replay.
Runtime and source-edit tests remain pending.

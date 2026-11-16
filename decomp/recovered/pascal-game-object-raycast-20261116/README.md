# Game object raycast and volume clipping callbacks

Five script callbacks control two native frame-changed callback slots on a
game object, query volume clipping, and enable TLF raycasting. The unit uses
borrowed views of game objects, their collision data, sync wrapper and state,
script root, and clip world. Their native owners retain allocation and lifetime
control; these views must never allocate, copy or free the underlying objects.

The script root, target and handle validation, clip-world lookup, sync-state
check, and frame-changed callbacks remain named native boundaries. The source
replaces the five script callback bodies but not those services. Next work is
to recover ownership and direct APIs for the sync state and clip limit before
calling this whole raycast subsystem editable. The nearby root-handle callback
uses a nested static link and is deferred without source credit.

Supported edits are the callback selection, clearing, TLF mode condition, and
volume-index comparison. Run
`decomp/experiments/game-object-raycast-20261116/verify.py` for fresh Pascal,
MAP, complete CFG, ABI and relocation replay proof. The mixed project installs
the five bodies; full EXE aggregation and edited behavior remain pending.

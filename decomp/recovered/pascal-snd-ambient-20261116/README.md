# Ambient sound lookup and fade bindings

This unit exposes two script callbacks: look up an ambient thread by name and
create it if absent, and set a sound handle's fade mode. The borrowed views of
the script root, submanager, ambient manager, thread and sound handle preserve
their native pointer ABI. The callback does not allocate or free these objects;
the native ambient manager owns lookup and creation. The `Name` pointer is only
borrowed during each call and is never stored by this source.

The script root, ambient manager accessor, thread lookup/creation and sound
fade action remain native boundaries. The new source removes only the two
script callback bodies, not the dependency on native sound objects. The next
ownership step is to recover those services with explicit lifetime contracts.

Supported edits are the absent-submanager fallback, ambient lookup/creation
sequence and fade Boolean choices. Run
`decomp/experiments/snd-ambient-20261116/verify.py` for fresh Pascal/MAP/CFG
and relocation replay proof. The mixed project installs these callbacks. The
aggregate full EXE and edited behavior path are still pending.

# LAN public selection and socket callbacks

Five script callbacks select chats, clans and members, or read the public
server's client socket host and port. The script root, submanager and public
server are borrowed native views. The callbacks do not allocate, copy or free
them. The native public server owns the selected lists and socket state.

The public-server selection methods and socket accessors remain named native
boundaries. This source replaces five script callback bodies but not the
server's data or lifetime management. The next step is to recover the server
selection API and ownership before claiming this subsystem editable.

Supported edits are argument passing to the three selections and socket
result handling. Run `decomp/experiments/lan-select-20261116/verify.py` for
fresh Pascal/MAP/CFG/ABI/replay proof. The mixed project installs these
callbacks. Aggregate full EXE and edited behavior remain pending.

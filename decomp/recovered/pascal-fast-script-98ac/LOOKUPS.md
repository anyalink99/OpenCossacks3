# Skeleton lists, face group lists and mesh extension lookup

The native engine owns the lists, their backing item arrays and their object
lifetime. The selected getters return borrowed items. The selected clear
methods follow native ownership and call the original Free and list Clear
operations. Material-cache traversal reuses the exact face-group cache
methods. FindExt returns the native registered class for a matching extension
using the original AnsiString ABI and cleanup order.

The source is shared with the skeleton and face group carrier in this
directory. Historical list types are compatible views for selected methods.
All allocation and full-object copy still rely on the native types.

Edit the selected bodies in GLVectorFileObjects.pas. Reproduce their byte
proof through the shared claim using
`python decomp/experiments/fast-script-98ad/verify.py`. Use the mixed build from
CONTRIBUTING.md for an intentional edit and verify lifetime, lookup and
cache propagation on owned meshes and frame lists. The edited EXE and
behavior fixture are pending.

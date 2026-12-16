# GLScene Imposter Render Point

Fresh compilation of `GLImposter.pas`, a detailed MAP, RTTI for the `RenderPoint` property, and the callback address relocation confirmed 85 bytes outside the frozen index: `SetRenderPoint` occupies `[0055E1A8,0055E1F7)` and `RenderPointFreed` occupies `[0055E1F8,0055E1FE)`.

The proof preserves the full CFG, ownership boundaries, event ABI, and exact replay. The native notification-removal bridge is verified through the render-point class's `Notification` slot and the full path to `RemoveFreeNotification`. For `RegisterCallBack` and `UnRegisterCallBack`, saved proofs, receiver class, and stack layout of the two method pointers are verified.

Re-run verification with `python decomp/experiments/glscene-imposter-renderpoint-20261122/verify.py`. Full checkpoint, source-edit check, and behavioral verification remain open; behavioral testing requires assigning, replacing, and freeing a render point with a live impostor builder.

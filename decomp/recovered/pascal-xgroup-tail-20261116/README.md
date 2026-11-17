# XGroup scalar and member-count source

`TGroup.MemberCount` forwards to the native-owned member list; `SignedUnit`
maps a stack Single to -1 or +1 at zero, preserving the native ST(0) return.
The group and list declarations are borrowed views and cannot be allocated,
copied as owners, or freed by this source. The list implementation, VMT and
object lifetimes remain native. Run the fresh verifier and the combined
checkpoint described in `CONTRIBUTING.md` after a source edit. A behavioral
edit requires an owned engine fixture; that stage is pending.

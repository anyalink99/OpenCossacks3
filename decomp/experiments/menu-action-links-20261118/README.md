# Menu action links

Sixteen methods add 1,008 unique source bytes, including 724 outside the
historical index. `TMenuActionLink` tests and propagates linked properties
through the menu item. `TMenuItem.SetAction` manages the link instance and
installs the change callback, `DoActionChange` and `ActionChange` apply action
state, and `Click` dispatches through the configured callback or action.

The item owns the link it allocates. The link borrows the item, action and
callback receivers. The [proof](proof.json) establishes VMT and DMT entries,
the published action setter, and the relocated two-word callback. It checks
native and compiled property offsets and preserves the inherited notification
protocol. Checked, enabled and group setters retain their native bodies
through their published entries. Native metadata, Windows menus and their
handles, and receiver-specific callbacks remain dependencies.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/menu-action-links-20261118/verify.py
```

Fresh Pascal, DLL, MAP, logs and proof are retained in `.local/menu-action-links`.
For an intentional edit, copy the [carrier and Delphi units](../../recovered/pascal-fast-vcl-117)
into an isolated experiment, repoint the layer and recheck its evidence.
Build the full EXE following [CONTRIBUTING.md](../../../CONTRIBUTING.md).
Check action detach, reassignment, removal and click dispatch in an owned
fixture. Source-edit, fixture and engine runtime verification are pending.

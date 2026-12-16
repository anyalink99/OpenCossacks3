# Off-Index VCL Standard Control Methods

34 `StdCtrls` bodies totaling 3,077 unique bytes outside the frozen index are included in the local build. The group covers selection, input, and caret position in edit boxes and Memo controls, list and combo box management, keyboard and mouse messages, and window control setup. [Inventory and bounds](forecast.json)

Ownership of each body is confirmed by an observed VMT or DMT in both images, IDR name, and fresh MAP with Pascal lines. The end is determined by the full reachable CFG and the next confirmed boundary. Padding is excluded from credit. Replay reproduced the original bytes. Windows and existing VCL objects retain ownership of windows, selection, and lists. [Proof](proof.json)

To verify an edit, build the [full EXE](../../recovered/README.md) from the working copy. In an isolated launch, exercise the corresponding selection, input, or choice change scenario and verify that neighboring controls keep their state. Edit and GUI checks remain pending.

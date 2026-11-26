# Formation logic overrides

The three virtual methods belong to TXFormationLogicLeftFlankDefence, TXFormationLogicRightFlankDefence, and TXFormationLogicRightFlankAttack. They prepare the positions of the game formation groups from the view and vectors held by TXFormationLogicBase. The callbacks reuse game-owned formation state and mark the caller-owned event as processed on completion. The right-side attack variant finalizes the update only on the branch where it changes the formation endpoints.

Each source derives from the previously installed sibling at 0x0079F318. Its own Pascal code captures the order of the group indices, condition evaluation and vector selection. The verifier checks the pointer in slot 1 of each named game VMT, the class parent, the native CODE target, interval ownership and complete compiler-generated CFG before relocation and exact replay. The three bodies are entirely outside the historical ranges index. The inherited calls and vector helpers retain their native address bindings. The source types describe borrowed views of the existing game objects.

Run verify.py under the recovery claim. For a change, edit the respective Pascal implementation and follow the source-edit full EXE procedure in CONTRIBUTING.md. Replaying formation orders on a saved game with all three variants and an edited formation event remains pending.

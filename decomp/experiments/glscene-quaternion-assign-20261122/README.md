# GLScene quaternion-list assignment

The [VectorLists Pascal unit](../../recovered/pascal-glscene-scene/svn-2004-06-30-GLScene/VectorLists.pas) supplies `TQuaternionList.Assign`. The relocated Assign slot and complete CFG establish ownership of 66 bytes outside the historical index. The method takes a borrowed `TPersistent` reference. It uses the inherited assignment path to prepare destination storage, then copies the contiguous quaternion payload when the source has the expected class. A nil source uses the established Clear path.

The [proof](proof.json) records the Pascal declaration and MAP bounds, the class and VMT entry, the entire CFG, and the relocation and replay evidence. The ancestor Assign witness checks the paired `SetCapacity` dispatch slots and the complete parent code's remaining operands. The typed class reference, inherited calls, and Delphi Move helper keep their established native bindings.

Run `verify.py` under the active batch claim to reproduce compilation and exact replay. For a source-edit check, change the conversion or nil path in a separate working clone, update the applicable proof, [build the mixed EXE](../../recovered/README.md), and exercise assignment from a quaternion list and from nil in an owned fixture. Source-edit and runtime stages are pending.

//@TfrmDebug.EditStateMachineModalPopUpMenuClick
unit GB008CF784;
interface
type
TX = class(TObject)
  procedure dep_008C3F78(P: Pointer);
  procedure dep_008C8A78(A: Int64);
  procedure dep_008C8AB8(A: Int64);
end;
TfrmDebug = class(TObject)
  Pad: array[0..$350-5] of Byte;
  F350: Pointer;
  procedure EditStateMachineModalPopUpMenuClick(Sender: TObject);
end;
function dep_008C39D0: TX;
procedure dep_008C3990;
implementation
procedure TX.dep_008C3F78(P: Pointer); begin end;
procedure TX.dep_008C8A78(A: Int64); begin end;
procedure TX.dep_008C8AB8(A: Int64); begin end;
function dep_008C39D0: TX; begin Result := nil; end;
procedure dep_008C3990; begin end;
procedure TfrmDebug.EditStateMachineModalPopUpMenuClick(Sender: TObject);
begin
  dep_008C39D0.dep_008C3F78(F350);
  dep_008C39D0.dep_008C8A78(0);
  dep_008C39D0.dep_008C8AB8(0);
  dep_008C3990;
end;
end.

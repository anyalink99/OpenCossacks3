unit GB008CF748;
interface
type
TD = class(TObject)
  procedure dep_008C3F78(P: TObject);
  procedure dep_008C8A78(A, B: Single);
  procedure dep_008C8AB8(A, B: Single);
  procedure dep_00479174;
end;
TX = class(TObject)
  Pad0: array[0..$350-5] of Byte;
  F350: TObject;
  procedure sub_008CF748(Sender: TObject);
end;
function dep_008C39D0: TD;
implementation
procedure TD.dep_008C3F78(P: TObject); begin end;
procedure TD.dep_008C8A78(A, B: Single); begin end;
procedure TD.dep_008C8AB8(A, B: Single); begin end;
procedure TD.dep_00479174; begin end;
function dep_008C39D0: TD; begin Result := nil; end;
procedure TX.sub_008CF748(Sender: TObject);
begin
  dep_008C39D0.dep_008C3F78(F350);
  dep_008C39D0.dep_008C8A78(0, 0);
  dep_008C39D0.dep_008C8AB8(0, 0);
  dep_008C39D0.dep_00479174;
end;
end.

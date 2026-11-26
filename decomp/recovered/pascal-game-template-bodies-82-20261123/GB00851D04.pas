unit GB00851D04;
interface
type
TP = class(TObject)
  procedure dep_00545BB0(S: Single);
end;
TQ = class(TObject)
  Pad0: array[0..$130-5] of Byte;
  F130: Boolean;
end;
TX = class(TObject)
  F4: Boolean;
  Pad0: array[0..$10-5-1] of Byte;
  F10: TQ;
  F14: TP;
  function dep_00852264: Single;
  function dep_00852284: Boolean;
  procedure dep_00851D84;
  procedure sub_00851D04(B: Boolean);
end;
implementation
procedure TP.dep_00545BB0(S: Single); begin end;
function TX.dep_00852264: Single; begin Result := 0; end;
function TX.dep_00852284: Boolean; begin Result := False; end;
procedure TX.dep_00851D84; begin end;
procedure TX.sub_00851D04(B: Boolean);
begin
  F4 := B;
  if F14 <> nil then
    F14.dep_00545BB0(dep_00852264);
  F10.F130 := dep_00852284;
  dep_00851D84;
end;
end.

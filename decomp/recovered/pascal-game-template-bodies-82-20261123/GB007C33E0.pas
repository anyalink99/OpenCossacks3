unit GB007C33E0;
interface
type
TQ = class(TObject)
  Pad: array[0..$24-5] of Byte;
  F24: Integer;
end;
TO1 = class(TObject)
  Pad: array[0..$28-5] of Byte;
  F28: TQ;
  function dep_00846764(Q: TQ): Boolean;
end;
TP = class(TObject)
  procedure dep_0078E448(B: Boolean);
end;
TX = class(TObject)
  Pad: array[0..$A0-5] of Byte;
  FA0: Boolean;
  Pad2: array[0..$A8-$A1-1] of Byte;
  FA8: TP;
  Pad3: array[0..$C8-$AC-1] of Byte;
  FC8: TO1;
  procedure sub_007C33E0(V: Integer);
end;
implementation
function TO1.dep_00846764(Q: TQ): Boolean; begin Result := False; end;
procedure TP.dep_0078E448(B: Boolean); begin end;
procedure TX.sub_007C33E0(V: Integer);
var O: TO1;
begin
  O := FC8;
  if not O.dep_00846764(O.F28) then begin
    FC8.F28.F24 := V;
    if FA0 and (FA8 <> nil) then FA8.dep_0078E448(True);
  end;
end;
end.

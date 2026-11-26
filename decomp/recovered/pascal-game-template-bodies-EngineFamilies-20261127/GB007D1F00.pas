unit GB007D1F00;
interface
type
TS = record V: Boolean; end;
TA = class(TObject)
  Pad: array[0..$128-4-1] of Byte;
  F128: TS;
  procedure dep_00569D28;
end;
TD = class(TObject)
  procedure dep_0086FC7C(A, B: Integer; C: Boolean);
end;
TOb = class(TObject)
  Pad: array[0..$A4-4-1] of Byte;
  FA4: TA;
  Pad2: array[0..$D4-$A8-1] of Byte;
  FD4: TD;
end;
TX = class(TObject)
  F4: Integer;
  F8: TOb;
  Pad: array[0..$EC-$C-1] of Byte;
  FEC: Pointer;
  procedure sub_007D1F00(A, B: Integer);
end;
implementation
procedure TA.dep_00569D28; begin end;
procedure TD.dep_0086FC7C(A, B: Integer; C: Boolean); begin end;
procedure TX.sub_007D1F00(A, B: Integer);
var S: TS; O: TOb;
begin
  B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; 
  if FEC = nil then
    F8.FD4.dep_0086FC7C(A, B, True)
  else
  begin
    O := F8;
    S := O.FA4.F128;
    O.FA4.F128.V := False;
    O.FA4.dep_00569D28;
    O.FD4.dep_0086FC7C(A, B, False);
    O.FA4.F128 := S;
  end;
end;
end.

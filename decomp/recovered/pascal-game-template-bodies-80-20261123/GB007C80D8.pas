unit GB007C80D8;
interface
type
T3C = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Byte;
  F12: Boolean;
end;
TC8 = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: T3C;
  function dep_00846754(A: T3C): Boolean;
end;
TA4 = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: Integer;
  procedure dep_0056A63C(T: Single);
end;
T58 = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA4;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: T58;
  Pad1: array[0..$A0-$5C-1] of Byte;
  FA0: Boolean;
  Pad2: array[0..$A4-$A1-1] of Byte;
  FA4: TA4;
  Pad3: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007C80D8(T: Single);
end;
implementation
function TC8.dep_00846754(A: T3C): Boolean; begin Result := False; end;
procedure TA4.dep_0056A63C(T: Single); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007C80D8(T: Single);
var I: Integer;
begin
  with FC8 do
    if not dep_00846754(F3C) then Exit;
  FA4.dep_0056A63C(T);
  if not FA0 and (FC8.F3C.F11 <> 3) then
    FA4.FF8 := F58.FA4.FF8;
  if FC8.F3C.F12 then
    for I := dep_004C9D90 - 1 downto 1 do
      dep_004C9D70(I).sub_007C80D8(T);
end;
end.

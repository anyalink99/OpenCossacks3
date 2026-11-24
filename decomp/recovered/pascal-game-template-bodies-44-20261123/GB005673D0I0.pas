unit GB005673D0I0;
interface
type
TV005673D0 = class;
TW005673D0_1 = class;
TW005673D0_2 = class;
TW005673D0_3 = class;
TV005673D0 = class(TObject)
  function dep_0056554C: Integer;
  function dep_005658F4(P0: Integer): TW005673D0_1;
  procedure sub_005673D0;
end;
TW005673D0_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW005673D0_3;
  F20: Boolean;
end;
TW005673D0_2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): Integer;
end;
TW005673D0_3 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW005673D0_2;
end;
procedure dep_0055DDA4(P0: Integer);
implementation
function TV005673D0.dep_0056554C: Integer;
begin Result := 0; end;
function TV005673D0.dep_005658F4(P0: Integer): TW005673D0_1;
begin Result := nil; end;
function TW005673D0_2.dep_0089DF30(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0055DDA4(P0: Integer);
begin end;
procedure TV005673D0.sub_005673D0;
var L0: Integer; I1: Integer; L2: TW005673D0_1; I4: Integer;
begin
  L0 := dep_0056554C;
  for I1 := (L0 - 1) downto 0 do begin
L2 := dep_005658F4(I1);
if (L2.F20) and (L2.F1C <> nil) then begin
for I4 := ((L2.F1C.F38.FC) - 1) downto 0 do begin
dep_0055DDA4(L2.F1C.F38.dep_0089DF30(I4));
end;
end;
end;
end;
end.

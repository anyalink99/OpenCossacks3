unit GB0057230C;
interface
type
TRd = function(A: Pointer; B: PChar; C, D, E, F: Integer; G: PInteger): Integer; cdecl;
TWr = procedure(A: Pointer; B: Integer; C: PChar; D, E: Integer); cdecl;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  Pad1: array[0..$1C-$18-1] of Byte;
  F1C: Integer;
  F20: PChar;
  Pad2: array[0..$28-$24-1] of Byte;
  F28: Integer;
  Pad3: array[0..$300-$2C-1] of Byte;
  F300: Integer;
  Pad4: array[0..$328-$304-1] of Byte;
  F328: Boolean;
  function sub_0057230C(P: Pointer): Boolean;
end;
var
  dep_008FC678: ^Integer;
  dep_008FBE1C: ^Integer;
procedure dep_00570F50;
procedure dep_00570C78;
implementation
procedure dep_00570F50; begin end;
procedure dep_00570C78; begin end;
function TX.sub_0057230C(P: Pointer): Boolean;
var N, I, R: Integer; L: Integer;
begin
  if not F328 then N := F1C else N := $8000;
  if F20 = nil then GetMem(F20, N);
  I := 0;
  while I < N do begin
    R := TRd(dep_008FC678^ + 0)(@F28, F20 + I, N - I, 0, 2, 1, @L);
    if R > 0 then Inc(I, R)
    else if R < 0 then dep_00570F50
    else Break;
  end;
  if I = 0 then begin Result := False; Exit; end;
  if P <> nil then begin
    TWr(dep_008FBE1C^ + 0)(P, F14, F20, I, F300);
    dep_00570C78;
  end;
  Result := True;
end;
end.

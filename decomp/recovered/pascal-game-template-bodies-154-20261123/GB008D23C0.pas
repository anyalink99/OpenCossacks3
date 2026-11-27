unit GB008D23C0;
interface
type PInteger = ^Integer;
type
TL = class(TObject)
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TL;
  F38: Integer;
  procedure dep_008D22F4;
  procedure sub_008D23C0;
end;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean;
implementation
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TObject; begin Result := nil; end;
function dep_008967B4(O: TObject; const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
procedure TX.dep_008D22F4; begin end;
procedure TX.sub_008D23C0;
begin
  if (F34.dep_0089909C > F38) and (TX(Pointer(Self)).F38 >= 0) then
    if dep_008967B4(F34.dep_008990A4(TX(Pointer(Self)).F38), 'CanSkip', True) then
      dep_008D22F4;
end;
end.

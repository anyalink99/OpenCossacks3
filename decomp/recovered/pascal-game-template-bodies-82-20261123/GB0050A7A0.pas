unit GB0050A7A0;
interface
type
TL = class(TObject)
  function dep_00424DAC(O: TObject): Integer;
  procedure dep_00424E9C(I: Integer; P: Pointer);
end;
TS = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: Integer;
  F104: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Byte;
  procedure sub_0050A7A0;
end;
var
  dep_00902EF8: TL;
  dep_008FC6AC: ^TS;
implementation
function TL.dep_00424DAC(O: TObject): Integer; begin Result := 0; end;
procedure TL.dep_00424E9C(I: Integer; P: Pointer); begin end;
procedure TX.sub_0050A7A0;
var I: Integer;
begin
  if F48 = 1 then begin
    if dep_00902EF8 <> nil then begin
      I := dep_00902EF8.dep_00424DAC(Self);
      if I >= 0 then dep_00902EF8.dep_00424E9C(I, nil);
    end;
  end else if F48 = 2 then begin
    with dep_008FC6AC^ do begin
      F100 := 0;
      F104 := F100;
    end;
  end;
end;
end.

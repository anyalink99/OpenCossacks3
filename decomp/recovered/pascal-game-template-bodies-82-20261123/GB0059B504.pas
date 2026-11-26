unit GB0059B504;
interface
type
TM = class(TObject)
  function dep_00870B20(const S: AnsiString): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TObject;
  Pad1: array[0..$104-$A4-1] of Byte;
  F104: AnsiString;
  F108: TM;
  procedure sub_0059B504(const Value: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TM.dep_00870B20(const S: AnsiString): TObject; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0059B504(const Value: AnsiString);
begin
  if not dep_0040BE30(F104, Value) then begin
    F104 := Value;
    if F108 <> nil then FA0 := F108.dep_00870B20(F104)
    else FA0 := nil;
  end;
end;
end.

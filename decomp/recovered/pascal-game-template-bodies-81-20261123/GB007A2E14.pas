unit GB007A2E14;
interface
type
TG = class(TObject)
  function dep_007C0104(const S: AnsiString): TObject;
end;
TQ = class(TObject)
  Pad: array[0..$30-4-1] of Byte;
  F30: TG;
  function dep_0078E3F4(const S: AnsiString): TObject;
end;
TM = class(TObject)
  function dep_0078F90C(const S: AnsiString): TQ;
end;
TX = class(TObject)
  Pad: array[0..$2C-4-1] of Byte;
  F2C: AnsiString;
  F30: AnsiString;
  F34: AnsiString;
  function dep_007A26E4: TM;
  function sub_007A2E14: TObject;
end;
implementation
function TG.dep_007C0104(const S: AnsiString): TObject; begin Result := nil; end;
function TQ.dep_0078E3F4(const S: AnsiString): TObject; begin Result := nil; end;
function TM.dep_0078F90C(const S: AnsiString): TQ; begin Result := nil; end;
function TX.dep_007A26E4: TM; begin Result := nil; end;
function TX.sub_007A2E14: TObject;
var O: TQ;
begin
  Result := nil;
  if (Length(F2C) > 0) and (dep_007A26E4 <> nil) then
  begin
    O := dep_007A26E4.dep_0078F90C(F2C);
    if O <> nil then
      if Length(F30) > 0 then
        Result := O.F30.dep_007C0104(F30)
      else if Length(F34) > 0 then
        Result := O.dep_0078E3F4(F34);
  end;
end;
end.

unit GB005D031C;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TV = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TObject;
  F50: TObject;
  F54: TObject;
  F58: TObject;
  F5C: TObject;
  F60: TObject;
  F64: TObject;
  F68: TObject;
  F6C: TObject;
  F70: TObject;
  F74: TObject;
  F78: TObject;
  F7C: TObject;
  F80: TObject;
  F84: TObject;
  F88: TObject;
  F8C: TObject;
  F90: TObject;
  F94: TObject;
  F98: TObject;
  Pad1: array[0..$258-$9C-1] of Byte;
  F258: Byte;
  F259: TES;
  procedure dep_005D0038;
  function sub_005D031C: TObject;
end;
implementation
procedure TV.dep_005D0038; begin end;
function TV.sub_005D031C: TObject;
begin
  if F258 = 1 then
  begin
    if (e2 in F259) and (e3 in F259) then
    begin
      if (e0 in F259) and (e1 in F259) then begin if F98 = nil then dep_005D0038; Result := F98; end
      else if e0 in F259 then begin if F90 = nil then dep_005D0038; Result := F90; end
      else if e1 in F259 then begin if F94 = nil then dep_005D0038; Result := F94; end
      else begin if F8C = nil then dep_005D0038; Result := F8C; end;
    end
    else if e2 in F259 then
    begin
      if (e0 in F259) and (e1 in F259) then begin if F78 = nil then dep_005D0038; Result := F78; end
      else if e0 in F259 then begin if F70 = nil then dep_005D0038; Result := F70; end
      else if e1 in F259 then begin if F74 = nil then dep_005D0038; Result := F74; end
      else begin if F6C = nil then dep_005D0038; Result := F6C; end;
    end
    else if e3 in F259 then
    begin
      if (e0 in F259) and (e1 in F259) then begin if F88 = nil then dep_005D0038; Result := F88; end
      else if e0 in F259 then begin if F80 = nil then dep_005D0038; Result := F80; end
      else if e1 in F259 then begin if F84 = nil then dep_005D0038; Result := F84; end
      else begin if F7C = nil then dep_005D0038; Result := F7C; end;
    end
    else
    begin
      if (e0 in F259) and (e1 in F259) then begin if F68 = nil then dep_005D0038; Result := F68; end
      else if e0 in F259 then begin if F60 = nil then dep_005D0038; Result := F60; end
      else if e1 in F259 then begin if F64 = nil then dep_005D0038; Result := F64; end
      else begin if F5C = nil then dep_005D0038; Result := F5C; end;
    end;
  end
  else
  begin
    if (e0 in F259) and (e1 in F259) then begin if F58 = nil then dep_005D0038; Result := F58; end
    else if e0 in F259 then begin if F50 = nil then dep_005D0038; Result := F50; end
    else if e1 in F259 then begin if F54 = nil then dep_005D0038; Result := F54; end
    else begin if F4C = nil then dep_005D0038; Result := F4C; end;
  end;
end;
end.

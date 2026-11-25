unit GB0085AC30;
interface
type
TW1 = class(TObject)
  function dep_0085A864: Integer;
  function dep_0085A834(I: Integer): TObject;
end;
TV0085AC30 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48, F4C, F50, F54, F58, F5C: TObject;
  F60: TW1;
  F64, F68, F6C, F70, F74, F78: TObject;
  F7C: TW1;
  F80: Byte;
  F81: Byte;
  Pad1: array[0..1] of Byte;
  F84: Integer;
  function sub_0085AC30: TObject;
end;
implementation
function TW1.dep_0085A864: Integer; begin Result := 0; end;
function TW1.dep_0085A834(I: Integer): TObject; begin Result := nil; end;
function TV0085AC30.sub_0085AC30: TObject;
var I: Integer;
begin
  if F80 = 1 then begin
    if F81 = 0 then Result := F48
    else if F81 = 1 then Result := F4C
    else if F81 = 2 then Result := F50
    else if F81 = 3 then Result := F54
    else if F81 = 4 then Result := F58
    else if F81 = 5 then Result := F5C
    else if F81 = 6 then begin
      I := F84;
      if (I >= 0) and (I < F60.dep_0085A864) then Result := F60.dep_0085A834(F84)
      else begin Result := nil; Exit; end;
    end;
  end else if F80 = 2 then begin
    if F81 = 0 then Result := F64
    else if F81 = 1 then Result := F68
    else if F81 = 2 then Result := F6C
    else if F81 = 3 then Result := F70
    else if F81 = 4 then Result := F74
    else if F81 = 5 then Result := F78
    else if F81 = 6 then begin
      I := F84;
      if (I >= 0) and (I < F7C.dep_0085A864) then Result := F7C.dep_0085A834(F84)
      else Result := nil;
    end;
  end else Result := nil;
end;
end.

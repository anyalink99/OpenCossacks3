unit GB007061C8v5;
interface
type
  TC0086724C = class(TObject) end;
  TQ = class(TObject)
    Pad: array[0..$2AF-4] of Byte;
    F2B0: TObject;
    F2B4: TObject;
    F2B8: TObject;
  end;
  TP = class(TObject)
    function dep_00710248: TQ;
  end;
  TX = class(TObject)
    Pad: array[0..$4B-4] of Byte;
    F4C: TP;
    function sub_007061C8(P: Integer): TObject;
  end;
function dep_004095CC(P: Pointer): Integer;
var dep_0086724C: TClass;
implementation
function TP.dep_00710248: TQ; begin Result := nil; end;
function dep_004095CC(P: Pointer): Integer; begin Result := 0; end;
function TX.sub_007061C8(P: Integer): TObject;
begin
  try
    if P = 0 then Result := nil
    else if P = -1 then Result := F4C.dep_00710248.F2B0
    else if P = -2 then Result := F4C.dep_00710248.F2B4
    else if P = -3 then Result := F4C.dep_00710248.F2B8
    else if P = -4 then Result := F4C.dep_00710248
    else if TObject(P) is dep_0086724C then Result := TObject(P) else Result := nil;
  except
    Result := nil;
  end;
end;
end.

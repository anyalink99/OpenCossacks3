unit GB00684E64;
interface
type TR = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  FV: Integer;
end;
TM = class(TObject)
  function dep_005B35F4(A: Integer): TR;
end;
TG = class(TObject)
  Pad0: array[0..$7C-5] of Byte;
  F7C: TM;
  function dep_005B72C0: Boolean;
end;
TH = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TG;
end;
TF = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TH;
end;
function dep_00705944: TF;
function sub_00684E64(A: Integer): Integer; stdcall;
implementation
function TG.dep_005B72C0: Boolean; begin Result := False; end;
function TM.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TF; begin Result := nil; end;
function sub_00684E64(A: Integer): Integer; stdcall;
var R: TR;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    R := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if R <> nil then Result := R.FV else Result := 0;
  except
  end;
end;
end.

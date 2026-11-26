unit GB00684980;
interface
type TR = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
end;
TG = class(TObject)
  function dep_005B72C0: Boolean;
  function dep_005BAB04(A: Integer): TR;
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
function sub_00684980(A: Integer): Boolean; stdcall;
implementation
function TG.dep_005B72C0: Boolean; begin Result := False; end;
function TG.dep_005BAB04(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TF; begin Result := nil; end;
function sub_00684980(A: Integer): Boolean; stdcall;
var R: TR;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    R := dep_00705944.F4C.F6C.dep_005BAB04(A);
    if R <> nil then Result := R.FC else Result := False;
  except
  end;
end;
end.

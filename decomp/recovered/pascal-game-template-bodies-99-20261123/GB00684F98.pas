unit GB00684F98;
interface
type TR = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Double;
  F30: AnsiString;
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
function dep_0040FC6C(D: Double): AnsiString;
procedure sub_00684F98(var S: AnsiString; A: Integer); stdcall;
implementation
function TG.dep_005B72C0: Boolean; begin Result := False; end;
function TM.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TF; begin Result := nil; end;
function dep_0040FC6C(D: Double): AnsiString; begin Result := ''; end;
procedure sub_00684F98(var S: AnsiString; A: Integer); stdcall;
var R: TR;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    R := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if R <> nil then S := R.F30 else S := '';
  except
  end;
end;
end.

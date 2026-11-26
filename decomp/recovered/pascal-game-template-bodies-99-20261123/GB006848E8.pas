unit GB006848E8;
interface
type TQ = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Boolean;
end;
TR = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TM = class(TObject)
  function dep_005B35F4(A: Integer): TR;
end;
TG = class(TObject)
  Pad0: array[0..$6C-5] of Byte;
  F6C: TG;
  Pad1: array[0..$7C-$70-1] of Byte;
  F7C: TM;
  function dep_005B72C0: Boolean;
  function dep_005BAB04(A: Integer): TQ;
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
function sub_006848E8(A: Integer): Boolean; stdcall;
implementation
function TG.dep_005B72C0: Boolean; begin Result := False; end;
function TG.dep_005BAB04(A: Integer): TQ; begin Result := nil; end;
function TM.dep_005B35F4(A: Integer): TR; begin Result := nil; end;
function dep_00705944: TF; begin Result := nil; end;
function sub_006848E8(A: Integer): Boolean; stdcall;
var R: TR; Q: TQ;
begin
  try
    if not dep_00705944.F4C.F6C.dep_005B72C0 then Exit;
    R := dep_00705944.F4C.F6C.F7C.dep_005B35F4(A);
    if R <> nil then Q := dep_00705944.F4C.F6C.dep_005BAB04(R.F10) else Q := nil;
    if Q <> nil then Result := Q.FC else Result := False;
  except
  end;
end;
end.

unit GB00655450;
//M sub_00655450
interface
type
TR = class(TObject)
  Pad0: array[0..$2C-$4-1] of Byte;
  F2C: Integer;
end;
TQ = class(TObject)
end;
TM = class(TObject)
  function dep_00747558(const S: AnsiString): TQ;
  function dep_007481E0(Q: TQ): TR;
end;
TH = class(TObject)
  Pad0: array[0..$168-$4-1] of Byte;
  F168: TM;
end;
TB = class(TObject)
  function dep_007C7D48: AnsiString;
end;
TG = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: TH;
  function dep_00706090(A: Integer): TB;
end;
function dep_00705944: TG;
function sub_00655450(A: Integer): Integer; stdcall;
implementation
function TM.dep_00747558(const S: AnsiString): TQ; begin Result := nil; end;
function TM.dep_007481E0(Q: TQ): TR; begin Result := nil; end;
function TB.dep_007C7D48: AnsiString; begin end;
function TG.dep_00706090(A: Integer): TB; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_00655450(A: Integer): Integer; stdcall;
var B: TB; Q: TQ; R: TR;
begin
  Result := 0;
  B := dep_00705944.dep_00706090(A);
  if B = nil then Exit;
  Q := dep_00705944.F4C.F168.dep_00747558(B.dep_007C7D48);
  if Q = nil then Exit;
  R := dep_00705944.F4C.F168.dep_007481E0(Q);
  if R = nil then Exit;
  Result := R.F2C;
end;
end.

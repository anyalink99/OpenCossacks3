unit GB006554E4;
interface
type
TQ = class(TObject)
  function dep_0074B068: Integer;
  function dep_0074B05C: Integer;
end;
TP = class(TObject)
end;
T168 = class(TObject)
  function dep_00747558(const S: AnsiString): TP;
  function dep_007481E0(P: TP): TQ;
end;
T4C = class(TObject)
  Pad0: array[0..$168-4-1] of Byte;
  F168: T168;
end;
TOb = class(TObject)
  function dep_007C7D48: AnsiString;
end;
TM = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
  function dep_00706090(N: Integer): TOb;
end;
function dep_00705944: TM;
function sub_006554E4(N: Integer): Integer; stdcall;
implementation
function TQ.dep_0074B068: Integer; begin end;
function TQ.dep_0074B05C: Integer; begin end;
function T168.dep_00747558(const S: AnsiString): TP; begin end;
function T168.dep_007481E0(P: TP): TQ; begin end;
function TOb.dep_007C7D48: AnsiString; begin end;
function TM.dep_00706090(N: Integer): TOb; begin end;
function dep_00705944: TM; begin end;
function sub_006554E4(N: Integer): Integer; stdcall;
var O: TOb; P: TP; Q: TQ;
begin
  Result := 0;
  O := dep_00705944.dep_00706090(N);
  if O <> nil then
  begin
    P := dep_00705944.F4C.F168.dep_00747558(O.dep_007C7D48);
    if P <> nil then
    begin
      Q := dep_00705944.F4C.F168.dep_007481E0(P);
      if Q <> nil then
        Result := Q.dep_0074B068 * Q.dep_0074B05C;
    end;
  end;
end;
end.

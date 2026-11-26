unit GB00655884;
interface
type
TR16 = record A, B, C, D: Integer; end;
TC = class(TObject)
  function dep_004CA428: TR16;
end;
TB = class(TObject)
  function dep_0078EDEC: Integer;
  function dep_0078E3E8(I: Integer): TC;
end;
TM = class(TObject)
  function dep_00706090(Id: Integer): TC;
  function dep_00706180(Id: Integer): TB;
end;
function dep_00705944: TM;
function dep_004A396C(const P1, P2: TR16): Single;
function sub_00655884(Id1, Id2: Integer): TC; stdcall;
implementation
function TC.dep_004CA428: TR16; begin end;
function TB.dep_0078EDEC: Integer; begin Result := 0; end;
function TB.dep_0078E3E8(I: Integer): TC; begin Result := nil; end;
function TM.dep_00706090(Id: Integer): TC; begin Result := nil; end;
function TM.dep_00706180(Id: Integer): TB; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function dep_004A396C(const P1, P2: TR16): Single; begin Result := 0; end;
function sub_00655884(Id1, Id2: Integer): TC; stdcall;
var I: Integer; Best, D: Single; A: TC; B: TB; C: TC;
begin
  Result := nil;
  A := dep_00705944.dep_00706090(Id1);
  B := dep_00705944.dep_00706180(Id2);
  if (A <> nil) and (B <> nil) then
  begin
    Best := 3.4E38;
    for I := 0 to B.dep_0078EDEC - 1 do
    begin
      C := B.dep_0078E3E8(I);
      D := dep_004A396C(A.dep_004CA428, C.dep_004CA428);
      if D < Best then
      begin
        Best := D;
        Result := C;
      end;
    end;
  end;
end;
end.

unit GB006EB104h;
//SYM sub_006EB104
interface
type
TI = class(TObject) Pad0: array[0..$14-5] of Byte; F14: AnsiString; end;
TA = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Cardinal): TI;
end;
TM = class(TObject) function dep_0070643C(A: TA): Pointer; end;
function dep_00705944: TM;
function sub_006EB104(I: Cardinal; A0: TA): AnsiString; pascal;
implementation
function TA.dep_008959B0: Integer; begin Result := 0; end;
function TA.dep_00895D5C(I: Cardinal): TI; begin Result := nil; end;
function TM.dep_0070643C(A: TA): Pointer; begin Result := nil; end;
function dep_00705944: TM; begin Result := nil; end;
function sub_006EB104(I: Cardinal; A0: TA): AnsiString; pascal;
var A: TA;
begin
  A := A0;

  if (dep_00705944.dep_0070643C(A) <> nil) and (I < A.dep_008959B0) then
    Result := A.dep_00895D5C(I).F14
  else
    Result := '';
end;
end.

unit GB006EACC0;
interface
type
TN = class(TObject)
  function dep_008955EC: WideString;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TG = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TL;
end;
PWArr = ^TWArr;
TWArr = array[0..1000] of WideString;
var
  dep_008FC6D8: PWArr;
  dep_008FBEE4: ^WideString;
function dep_00705944: TG;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
procedure sub_006EACC0(N: Integer; A: Integer); stdcall;
implementation
function TN.dep_008955EC: WideString; begin end;
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure sub_006EACC0(N: Integer; A: Integer); stdcall;
begin
  A := dep_004A6E54(A, 0, $FF);
  if (dep_00705944.F74 <> nil) and (N >= 0) and (N < dep_00705944.F74.dep_008959B0) then
    dep_008FC6D8^[A] := dep_00705944.F74.dep_00895D5C(N).dep_008955EC
  else
    dep_008FC6D8^[A] := dep_008FBEE4^;
end;
end.

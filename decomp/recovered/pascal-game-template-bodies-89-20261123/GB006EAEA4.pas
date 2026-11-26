unit GB006EAEA4;
interface
type
TWArr = array[0..255] of WideString;
PWArr = ^TWArr;
PWideString = ^WideString;
TE = class(TObject)
  function dep_008955EC: WideString;
end;
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TM = class(TObject)
  function dep_0070643C(N: TN): Pointer;
end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
function dep_00705944: TM;
procedure sub_006EAEA4(N: TN; I, K: Integer); stdcall;
var dep_008FC6D8: PWArr; dep_008FBEE4: PWideString;
implementation
function TE.dep_008955EC: WideString; begin end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
function TM.dep_0070643C(N: TN): Pointer; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_006EAEA4(N: TN; I, K: Integer); stdcall;
begin
  K := dep_004A6E54(K, 0, 255);
  if (dep_00705944.dep_0070643C(N) <> nil) and (I >= 0) and (I < N.dep_008959B0) then
    dep_008FC6D8^[K] := N.dep_00895D5C(I).dep_008955EC
  else
    dep_008FC6D8^[K] := dep_008FBEE4^;
end;
end.

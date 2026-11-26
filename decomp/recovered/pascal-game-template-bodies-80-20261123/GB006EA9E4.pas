unit GB006EA9E4;
interface
type
TWArr = array[0..255] of WideString;
PWArr = ^TWArr;
TL = class(TObject)
  function dep_00896C48(A: Integer; B: Integer): WideString;
end;
TG = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TL;
end;
var
  dep_008FC6D8: PWArr;
  dep_008FBEE4: ^WideString;
function dep_00705944: TG;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
procedure sub_006EA9E4(A, B: Integer); stdcall;
implementation
function TL.dep_00896C48(A: Integer; B: Integer): WideString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure sub_006EA9E4(A, B: Integer); stdcall;
begin
  B := dep_004A6E54(B, 0, 255);
  if dep_00705944.F74 <> nil then
    dep_008FC6D8^[B] := dep_00705944.F74.dep_00896C48(A, 0)
  else
    dep_008FC6D8^[B] := dep_008FBEE4^;
end;
end.

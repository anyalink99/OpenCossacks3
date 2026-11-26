unit GB006EA8E0;
interface
type
TWArr = array[0..255] of WideString;
PWArr = ^TWArr;
TA = class(TObject)
  procedure dep_00897250(B: Integer; const S: WideString);
end;
TG = class(TObject)
  function dep_0070643C(A: TA): Pointer;
end;
var
  dep_008FC6D8: PWArr;
function dep_00705944: TG;
function dep_004A6E54(V, Lo, Hi: Integer): Integer;
procedure sub_006EA8E0(A: TA; B: Integer; C: Integer); stdcall;
implementation
procedure TA.dep_00897250(B: Integer; const S: WideString); begin end;
function TG.dep_0070643C(A: TA): Pointer; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure sub_006EA8E0(A: TA; B: Integer; C: Integer); stdcall;
begin
  C := dep_004A6E54(C, 0, 255);
  if dep_00705944.dep_0070643C(A) <> nil then
    A.dep_00897250(B, dep_008FC6D8^[C]);
end;
end.

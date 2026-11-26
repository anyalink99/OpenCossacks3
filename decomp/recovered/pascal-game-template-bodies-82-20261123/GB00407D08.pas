unit GB00407D08;
interface
var
  dep_008F20B4: Integer;
function dep_00407D00: Pointer;
function dep_00407CF4(P: Pointer): Pointer;
procedure dep_00405350(Code: Integer);
procedure dep_00407CEC(Index: Integer; Value: Pointer); stdcall;
procedure sub_00407D08;
implementation
function dep_00407D00: Pointer; begin Result := nil; end;
function dep_00407CF4(P: Pointer): Pointer; begin Result := nil; end;
procedure dep_00405350(Code: Integer); begin end;
procedure dep_00407CEC(Index: Integer; Value: Pointer); stdcall; begin end;
procedure sub_00407D08;
var P, Q: Pointer;
begin
  P := dep_00407D00;
  if P <> nil then begin
    if dep_008F20B4 = -1 then
      dep_00405350(226);
    Q := dep_00407CF4(P);
    if Q = nil then
      dep_00405350(226)
    else
      dep_00407CEC(dep_008F20B4, Q);
  end;
end;
end.

unit GB006F8A04;
interface
function sub_006F8A04(S: string): Boolean; stdcall;
var dep_008FA4F4: Boolean;
implementation
uses GC00904954;
function dep_00703C60: Pointer; begin Result := nil; end;
function dep_006F415C(P: Pointer): Boolean; begin Result := False; end;
function dep_006ED1F0(const S: string): Boolean; begin Result := False; end;
procedure dep_00703C04(P: Pointer); begin end;
function sub_006F8A04(S: string): Boolean; stdcall;
begin
  dep_008FA4F4 := False;
  Result := (dep_006F415C(dep_00703C60) or dep_006ED1F0(S)) and Assigned(dep_00904954) and dep_00904954();
  if Result then
  begin
    dep_008FA4F4 := True;
    dep_00703C04(nil);
  end;
end;
end.

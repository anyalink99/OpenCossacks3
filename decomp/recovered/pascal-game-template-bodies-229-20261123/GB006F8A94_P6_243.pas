unit GB006F8A94_P6_243;
//VA 006F8A94 SIZE 243
//SYM sub_006F8A94
//EXTRA GC00904954_P6
//NOTE hand-written: Steam start-up with a progress Step out-parameter and Exit paths inside try/except (siblings 006F8A04/006ECCA0 accepted); Steam entry procvar of the DLL unit via its imported-data cell
interface
function sub_006F8A94(S: string; var Step: Integer): Boolean; stdcall;
var dep_008FA4F4: Boolean;
implementation
uses GC00904954_P6;
procedure dep_00703C60; begin end;
function dep_006F415C: Boolean; begin Result := False; end;
function dep_006ED1F0(const S: string): Boolean; begin Result := False; end;
procedure dep_00703C04(P: Pointer); begin end;
function sub_006F8A94(S: string; var Step: Integer): Boolean; stdcall;
begin
  try
    Step := 1;
    Result := False;
    dep_008FA4F4 := False;
    dep_00703C60;
    Step := 2;
    if not dep_006F415C and not dep_006ED1F0(S) then Exit;
    Step := 3;
    if not Assigned(dep_00904954) then Exit;
    Step := 4;
    if not dep_00904954 then Exit;
    Step := 5;
    dep_00703C04(nil);
    dep_008FA4F4 := True;
    Step := 0;
    Result := True;
  except
    Result := False;
  end;
end;
end.

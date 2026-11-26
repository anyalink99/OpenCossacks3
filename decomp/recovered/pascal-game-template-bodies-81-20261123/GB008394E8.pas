unit GB008394E8;
interface
type
TW = class(TObject)
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
end;
TX = class(TObject)
  F4: Integer;
  F8: Boolean;
  F9: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  function V5: AnsiString; virtual;
  function sub_008394E8(A: TW): Boolean;
end;
implementation
procedure TW.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TW.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end; procedure TX.V4; begin end;
function TX.V5: AnsiString; begin end;
function TX.sub_008394E8(A: TW): Boolean;
var S: AnsiString;
begin
  Result := False;
  if A <> nil then begin
    A.dep_00895DFC(F8, 'Enabled');
    A.dep_00895DFC(F9, 'Static');
    S := V5;
    A.dep_00895F6C(S, 'ClassName');
    Result := True;
  end;
end;
end.

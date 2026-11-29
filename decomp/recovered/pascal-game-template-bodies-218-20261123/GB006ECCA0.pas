unit GB006ECCA0;
interface
var
  dep_008FA4E4: AnsiString;
  dep_008FA4E8: Integer;
  dep_00904940: Pointer;
  dep_00904944: Pointer;
  dep_00904948: Pointer;
procedure dep_006ECE00;
function dep_0040CEB0(const S: AnsiString): Boolean;
function dep_0040836C(Name: PChar): Integer; stdcall;
function dep_006ECC98(H: Integer; Name: PChar): Pointer;
function sub_006ECCA0(Name: PChar): Boolean;
implementation
procedure dep_006ECE00; begin end;
function dep_0040CEB0(const S: AnsiString): Boolean; begin Result := False; end;
function dep_0040836C(Name: PChar): Integer; stdcall; begin Result := 0; end;
function dep_006ECC98(H: Integer; Name: PChar): Pointer; begin Result := nil; end;
function sub_006ECCA0(Name: PChar): Boolean;
begin
  try
    Result := False;
    dep_006ECE00;
    if Length(string(Name)) = 0 then
      Name := PChar(dep_008FA4E4);
    if dep_0040CEB0(string(Name)) then
      dep_008FA4E8 := dep_0040836C(Name);
    if dep_008FA4E8 = 0 then begin
      dep_006ECE00;
      Exit;
    end;
    dep_008FA4E4 := Name;
    dep_00904940 := dep_006ECC98(dep_008FA4E8, 'InitSteam');
    dep_00904944 := dep_006ECC98(dep_008FA4E8, 'SteamTriggerAchievements');
    dep_00904948 := dep_006ECC98(dep_008FA4E8, 'SteamClearAchievements');
    Result := True;
  except
    dep_006ECE00;
  end;
end;
end.

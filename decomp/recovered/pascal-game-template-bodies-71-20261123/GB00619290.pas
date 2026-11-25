unit GB00619290;
interface
type
TW1 = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
end;
TH = class(TObject)
  function dep_0056A838(const S: AnsiString): TObject;
end;
TG = class(TObject)
  function dep_007D0280: TH;
end;
TC007C3160 = class(TG) end;
TV00619290 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..7] of Byte;
  F14: Integer;
  Pad1: array[0..4] of Byte;
  F1D: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function dep_004CC5C8: TG;
  procedure dep_00618C1C(O: TObject);
  procedure dep_00618C34(O: TObject);
  function dep_00618C64: AnsiString;
  procedure dep_00618CA8(const S: AnsiString);
  function sub_00619290(A: TW1): Boolean;
end;
implementation
function TW1.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin Result := ''; end;
function TW1.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
function TW1.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TH.dep_0056A838(const S: AnsiString): TObject; begin Result := nil; end;
function TG.dep_007D0280: TH; begin Result := nil; end;
procedure TV00619290.V0; begin end; procedure TV00619290.V1; begin end; procedure TV00619290.V2; begin end;
procedure TV00619290.V3(const S: AnsiString); begin end;
function TV00619290.dep_004CC5C8: TG; begin Result := nil; end;
procedure TV00619290.dep_00618C1C(O: TObject); begin end;
procedure TV00619290.dep_00618C34(O: TObject); begin end;
function TV00619290.dep_00618C64: AnsiString; begin Result := ''; end;
procedure TV00619290.dep_00618CA8(const S: AnsiString); begin end;
function TV00619290.sub_00619290(A: TW1): Boolean;
begin
  Result := False;
  if (A <> nil) and (dep_004CC5C8 is TC007C3160) then begin
    V3(A.dep_00896BAC('Name', F8));
    if A.dep_008967B4('Static', False) then
      dep_00618C1C(dep_004CC5C8.dep_007D0280.dep_0056A838(A.dep_00896BAC('StateMachine', '')))
    else
      dep_00618C34(dep_004CC5C8.dep_007D0280.dep_0056A838(A.dep_00896BAC('StateMachine', '')));
    dep_00618CA8(A.dep_00896BAC('StateName', dep_00618C64));
    F14 := A.dep_00896A8C('Interval', F14);
    F1D := A.dep_008967B4('Enabled', F1D);
    Result := True;
  end;
end;
end.

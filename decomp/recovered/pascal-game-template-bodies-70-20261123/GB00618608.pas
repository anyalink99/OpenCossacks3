unit GB00618608;
interface
type
TW00618608_0 = class;
TV00618608 = class;
TW00618608_2 = class;
TW00618608_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_008959F8(const P0: AnsiString): TW00618608_0;
end;
TV00618608 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..3] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Single;
  F1C: Boolean;
  Pad2: array[0..2] of Byte;
  F20: TW00618608_2;
  Pad3: array[0..3] of Byte;
  F28: Double;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const P0: AnsiString); virtual;
  function dep_00617FCC: AnsiString;
  procedure dep_00617FFC(const P0: AnsiString);
  function sub_00618608(A: TW00618608_0): Boolean;
end;
TW00618608_2 = class(TObject)
  procedure dep_00617CDC(P0: TW00618608_0);
end;
implementation
function TW00618608_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW00618608_0.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
begin Result := 0; end;
function TW00618608_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
function TW00618608_0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
begin Result := False; end;
function TW00618608_0.dep_008959F8(const P0: AnsiString): TW00618608_0;
begin Result := nil; end;
procedure TV00618608.V0;
begin end;
procedure TV00618608.V1;
begin end;
procedure TV00618608.V2;
begin end;
procedure TV00618608.V3(const P0: AnsiString);
begin end;
function TV00618608.dep_00617FCC: AnsiString;
begin Result := ''; end;
procedure TV00618608.dep_00617FFC(const P0: AnsiString);
begin end;
procedure TW00618608_2.dep_00617CDC(P0: TW00618608_0);
begin end;
function TV00618608.sub_00618608(A: TW00618608_0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    V3(A.dep_00896BAC('Name', F8));
    F10 := A.dep_00896A8C('StateIndex', F10);
    dep_00617FFC(A.dep_00896BAC('StateName', dep_00617FCC));
    F14 := A.dep_00896A8C('Interval', F14);
    F18 := A.dep_00896B1C('DeltaTime', F18);
    F1C := A.dep_008967B4('Enabled', F1C);
    F28 := A.dep_00896B1C('ProgressLastTime', F28);
    F20.dep_00617CDC(A.dep_008959F8('Conditions'));
    Result := True;
  end;
end;
end.

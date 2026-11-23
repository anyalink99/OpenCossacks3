unit GB00806A38;
interface
type
TW00806A38_0 = class;
TV00806A38 = class;
TW00806A38_2 = class;
TW00806A38_3 = class;
TW00806A38_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV00806A38 = class(TObject)
  F4: AnsiString;
  F8: Single;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: TW00806A38_2;
  F30: TW00806A38_3;
  procedure sub_00806A38(A: TW00806A38_0; B: Integer);
end;
TW00806A38_2 = class(TObject)
  procedure dep_00806958(P0: Integer);
end;
TW00806A38_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
implementation
function TW00806A38_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW00806A38_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
function TW00806A38_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW00806A38_2.dep_00806958(P0: Integer);
begin end;
procedure TW00806A38_3.V0;
begin end;
procedure TW00806A38_3.V1;
begin end;
procedure TW00806A38_3.V2(P0: Integer);
begin end;
procedure TV00806A38.sub_00806A38(A: TW00806A38_0; B: Integer);
begin
  if A = nil then Exit;
  F4 := A.dep_00896BAC('Name', F4);
  F8 := A.dep_00896B1C('CriticalDist', F8);
  FC := A.dep_00896B1C('TurnStep', FC);
  F10 := A.dep_00896B1C('MaxTurnStep', F10);
  F14 := A.dep_00896B1C('Scale', F14);
  F18 := A.dep_00896B1C('CircularAngle', F18);
  F1C := A.dep_00896B1C('BreakLineDist', F1C);
  F20 := A.dep_00896B1C('BreakLineShift', F20);
  F24 := A.dep_00896B1C('StraightDist', F24);
  F28 := A.dep_00896B1C('MaxConnectAngle', F28);
  F2C.dep_00806958(A.dep_008959F8('DecalInfos'));
  F30.V2(A.dep_008959F8('EndDecalInfo'));
end;
end.

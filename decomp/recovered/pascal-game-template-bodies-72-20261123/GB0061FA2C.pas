unit GB0061FA2C;
interface
type
TVec = record X, Y, Z: Single; end;
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec;
  function dep_00896A8C(const P0: AnsiString; P1: Integer): Integer;
end;
TV0061FA2C = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: TVec;
  F28: Boolean;
  F2C: Single;
  F30: Single;
  F34: TVec;
  F40: TVec;
  F4C: Boolean;
  F50: Integer;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_0061FA2C(A: TW0): Boolean;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString; begin Result := ''; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean; begin Result := False; end;
function TW0.dep_00896B1C(const P0: AnsiString; P1: Single): Single; begin Result := 0; end;
function TW0.dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec; begin end;
function TW0.dep_00896A8C(const P0: AnsiString; P1: Integer): Integer; begin Result := 0; end;
procedure TV0061FA2C.V0; begin end; procedure TV0061FA2C.V1; begin end; procedure TV0061FA2C.V2; begin end;
procedure TV0061FA2C.V3(const S: AnsiString); begin end;
function TV0061FA2C.sub_0061FA2C(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    V3(A.dep_00896BAC('Name', F8));
    FC := A.dep_00896B1C('DeltaTime', FC);
    F10 := A.dep_00896B1C('ProgressTime', F10);
    F14 := A.dep_00896B1C('MaxAngle', F14);
    F18 := A.dep_00896B1C('TiltKoef', F18);
    F1C := A.dep_008974F4('PreviousDirection', F1C, 3);
    F28 := A.dep_008967B4('ReachHeight', F28);
    F2C := A.dep_00896B1C('Height', F2C);
    F30 := A.dep_00896B1C('ReachHeightSpeed', F30);
    F34 := A.dep_008974F4('LeftBorder', F34, 3);
    F40 := A.dep_008974F4('RightBorder', F40, 3);
    F4C := A.dep_008967B4('CalculatedBorders', F4C);
    F50 := A.dep_00896A8C('SpeedDir', F50);
    Result := True;
  end;
end;
end.

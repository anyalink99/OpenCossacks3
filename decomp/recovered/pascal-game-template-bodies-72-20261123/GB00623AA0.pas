unit GB00623AA0;
interface
type
TVec = record X, Y, Z: Single; end;
TW0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec;
end;
TV00623AA0 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  Pad0: array[0..$50-$C-1] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  F5C: TVec;
  F68: AnsiString;
  F6C: AnsiString;
  F70: Single;
  F74: Single;
  F78: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  procedure dep_00620D38(A: TW0);
  function sub_00623AA0(A: TW0): Boolean;
end;
implementation
function TW0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString; begin Result := ''; end;
function TW0.dep_008967B4(const P0: AnsiString; P1: Boolean): Boolean; begin Result := False; end;
function TW0.dep_00896B1C(const P0: AnsiString; P1: Single): Single; begin Result := 0; end;
function TW0.dep_008974F4(const P0: AnsiString; const V: TVec; N: Integer): TVec; begin end;
procedure TV00623AA0.V0; begin end; procedure TV00623AA0.V1; begin end; procedure TV00623AA0.V2; begin end;
procedure TV00623AA0.V3(const S: AnsiString); begin end;
procedure TV00623AA0.dep_00620D38(A: TW0); begin end;
function TV00623AA0.sub_00623AA0(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    dep_00620D38(A);
    V3(A.dep_00896BAC('Name', F8));
    F50 := A.dep_00896B1C('HSpeed', F50);
    F54 := A.dep_00896B1C('HDeceleration ', F54);
    F58 := A.dep_008967B4('IsThrown', F58);
    F59 := A.dep_008967B4('Fallen', F59);
    F5A := A.dep_008967B4('RotateToTangent', F5A);
    F5C := A.dep_008974F4('TargetPosition', F5C, 3);
    F68 := A.dep_00896BAC('OnTerrainCollideEvent', F68);
    F6C := A.dep_00896BAC('OnStopEvent', F6C);
    F70 := A.dep_00896B1C('OnceEnergyLoss', F70);
    F74 := A.dep_00896B1C('DecFactor', F74);
    F78 := A.dep_008967B4('RayCastWater', F78);
    Result := True;
  end;
end;
end.

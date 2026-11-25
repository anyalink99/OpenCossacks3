unit GB00623D2C;
interface
type
TVec = record X, Y, Z: Single; end;
TW0 = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00897600(const P0: AnsiString; const V: TVec; N: Integer);
end;
TV00623D2C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  Pad1: array[0..67] of Byte;
  F50: Single;
  F54: Single;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad2: array[0..0] of Byte;
  F5C: TVec;
  F68: AnsiString;
  F6C: AnsiString;
  F70: Single;
  F74: Single;
  F78: Boolean;
  function dep_00620FFC(A: TW0): Boolean;
  function sub_00623D2C(A: TW0): Boolean;
end;
implementation
procedure TW0.dep_008971C4(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0.dep_00896E90(const P0: AnsiString; P1: Boolean);
begin end;
procedure TW0.dep_0089713C(const P0: AnsiString; P1: Single);
begin end;
procedure TW0.dep_00897600(const P0: AnsiString; const V: TVec; N: Integer);
begin end;
function TV00623D2C.dep_00620FFC(A: TW0): Boolean;
begin Result := False; end;
function TV00623D2C.sub_00623D2C(A: TW0): Boolean;
begin
  Result := False;
  if A <> nil then begin
    dep_00620FFC(A);
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_0089713C('HSpeed', F50);
    A.dep_0089713C('HDeceleration ', F54);
    A.dep_00896E90('IsThrown', F58);
    A.dep_00896E90('Fallen', F59);
    A.dep_00896E90('RotateToTangent', F5A);
    A.dep_00897600('TargetPosition', F5C, 3);
    A.dep_008971C4('OnTerrainCollideEvent', F68);
    A.dep_008971C4('OnStopEvent', F6C);
    A.dep_0089713C('OnceEnergyLoss', F70);
    A.dep_0089713C('DecFactor', F74);
    A.dep_00896E90('RayCastWater', F78);
    Result := True;
  end;
end;
end.

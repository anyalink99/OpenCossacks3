unit GB0061FCD4;
interface
type
TVec = record X, Y, Z: Single; end;
TW = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00897600(const P0: AnsiString; const P1: TVec; N: Integer);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_008970B0(const P0: AnsiString; P1: Integer);
end;
TV0061FCD4 = class(TObject)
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
  function sub_0061FCD4(A: TW): Boolean;
end;
implementation
procedure TW.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW.dep_0089713C(const P0: AnsiString; P1: Single); begin end;
procedure TW.dep_00897600(const P0: AnsiString; const P1: TVec; N: Integer); begin end;
procedure TW.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TW.dep_008970B0(const P0: AnsiString; P1: Integer); begin end;
function TV0061FCD4.sub_0061FCD4(A: TW): Boolean;
begin
  Result := False;
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_0089713C('DeltaTime', FC);
    A.dep_0089713C('ProgressTime', F10);
    A.dep_0089713C('MaxAngle', F14);
    A.dep_0089713C('TiltKoef', F18);
    A.dep_00897600('PreviousDirection', F1C, 3);
    A.dep_00896E90('ReachHeight', F28);
    A.dep_0089713C('Height', F2C);
    A.dep_0089713C('ReachHeightSpeed', F30);
    A.dep_00897600('LeftBorder', F34, 3);
    A.dep_00897600('RightBorder', F40, 3);
    A.dep_00896E90('CalculatedBorders', F4C);
    A.dep_008970B0('SpeedDir', F50);
    Result := True;
  end;
end;
end.

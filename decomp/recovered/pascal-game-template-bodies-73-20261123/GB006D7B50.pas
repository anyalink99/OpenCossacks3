unit GB006D7B50;
interface
type
TW = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00897CC8(const P0: AnsiString; P1: TObject);
  procedure dep_00897B0C(const P0: AnsiString; P1: Integer; P2: Integer);
end;
TV = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: AnsiString;
  F14, F15, F16: Boolean;
  F18: Single;
  F1C: Boolean;
  F20, F24, F28, F2C, F30, F34, F38, F3C: Single;
  F40, F41: Boolean;
  F44: TObject;
  F48: Byte;
  F4C: Integer;
  F50: Byte;
  F54: Integer;
  F58: Byte;
  F5C: Integer;
  F60, F64: Single;
  function sub_006D7B50(A: TW): Boolean;
end;
var dep_008FA4D4: array[Byte] of AnsiString;
implementation
procedure TW.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TW.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TW.dep_0089713C(const P0: AnsiString; P1: Single); begin end;
procedure TW.dep_00897CC8(const P0: AnsiString; P1: TObject); begin end;
procedure TW.dep_00897B0C(const P0: AnsiString; P1: Integer; P2: Integer); begin end;
function TV.sub_006D7B50(A: TW): Boolean;
begin
  if A <> nil then begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_008971C4('KeyEff', F10);
    A.dep_00896E90('Enable', F14);
    A.dep_00896E90('DistXZ', F15);
    A.dep_00896E90('DistBoundingObj', F16);
    A.dep_0089713C('ScaleBoundingObj', F18);
    A.dep_00896E90('DistBoundingOwn', F1C);
    A.dep_0089713C('ScaleBoundingOwn', F20);
    A.dep_0089713C('LerpTime', F24);
    A.dep_0089713C('StartAlpha', F28);
    A.dep_0089713C('MinAlpha', F2C);
    A.dep_0089713C('MaxAlpha', F30);
    A.dep_0089713C('MinDist', F34);
    A.dep_0089713C('MaxDist', F38);
    A.dep_0089713C('Radius', F3C);
    A.dep_00896E90('FadeChildren', F40);
    A.dep_00896E90('FilterVisible', F41);
    A.dep_00897CC8('FilterRaceTag', F44);
    A.dep_008971C4('ConditRaceTag', dep_008FA4D4[F48]);
    A.dep_00897B0C('FilterPlrName', F4C, 0);
    A.dep_008971C4('ConditPlrName', dep_008FA4D4[F50]);
    A.dep_00897B0C('FilterBasName', F54, 0);
    A.dep_008971C4('ConditBasName', dep_008FA4D4[F58]);
    A.dep_0089713C('FilterBoundMin', F60);
    A.dep_0089713C('FilterBoundMax', F64);
    Result := True;
  end else
    Result := False;
end;
end.

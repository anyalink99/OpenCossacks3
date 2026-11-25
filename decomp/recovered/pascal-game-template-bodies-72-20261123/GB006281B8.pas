unit GB006281B8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TWr = class(TObject)
  procedure dep_008971C4(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00896E90(const P0: AnsiString; P1: Boolean);
  procedure dep_0089713C(const P0: AnsiString; P1: Single);
  procedure dep_00897600(const P0: AnsiString; const V: TVec3; N: Integer);
end;
TV006281B8 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: TVec3;
  F1C: Single;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: TVec3;
  F38: Single;
  F3C: Single;
  F40: Single;
  F44: Single;
  F48: TVec3;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Single;
  F64: Single;
  F68: Boolean;
  F69: Boolean;
  function sub_006281B8(A: TWr): Boolean;
end;
implementation
procedure TWr.dep_008971C4(const P0: AnsiString; const P1: AnsiString); begin end;
procedure TWr.dep_00896E90(const P0: AnsiString; P1: Boolean); begin end;
procedure TWr.dep_0089713C(const P0: AnsiString; P1: Single); begin end;
procedure TWr.dep_00897600(const P0: AnsiString; const V: TVec3; N: Integer); begin end;
function TV006281B8.sub_006281B8(A: TWr): Boolean;
begin
  Result := False;
  if A <> nil then
  begin
    A.dep_008971C4('ClassName', ClassName);
    A.dep_008971C4('Name', F8);
    A.dep_0089713C('StartTime', FC);
    A.dep_00897600('StartScale', F10, 3);
    A.dep_0089713C('StartWidth', F1C);
    A.dep_0089713C('StartHeight', F20);
    A.dep_0089713C('StartTexRoll', F24);
    A.dep_0089713C('LifeTime', F28);
    A.dep_00897600('LifeScale', F2C, 3);
    A.dep_0089713C('LifeWidth', F38);
    A.dep_0089713C('LifeHeight', F3C);
    A.dep_0089713C('LifeTexRoll', F40);
    A.dep_0089713C('EndTime', F44);
    A.dep_00897600('EndScale', F48, 3);
    A.dep_0089713C('EndWidth', F54);
    A.dep_0089713C('EndHeight', F58);
    A.dep_0089713C('EndTexRoll', F5C);
    A.dep_0089713C('TimeBegin', F60);
    A.dep_0089713C('TimeCurr', F64);
    A.dep_00896E90('Loop', F68);
    A.dep_00896E90('DestroyOnEnd', F69);
    Result := True;
  end;
end;
end.

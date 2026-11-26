unit GB008454A8;
interface
type
TL = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure vClear; virtual; abstract;
end;
TR = class(TObject)
  F4, F8: Integer;
  FC: AnsiString;
  F10: Integer;
  F14: AnsiString;
  F18, F19, F1A, F1B, F1C, F1D, F1E, F1F, F20, F21, F22: Boolean;
  Pad23: Byte;
  F24, F28, F2C: TL;
  F30, F34: Integer;
  F38: Boolean;
  F3C, F40, F44, F48: AnsiString;
  F4C: Boolean;
end;
TCo = class(TObject)
  procedure dep_00425D38;
  procedure dep_00849414(S: Integer);
  function dep_0084935C: TR;
end;
TN = class(TObject)
  function dep_00895E58(var S: Integer; const N: AnsiString): Boolean;
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
  function dep_00896A8C(const N: AnsiString; D: Integer): Integer;
  function dep_008967B4(const N: AnsiString; D: Boolean): Boolean;
  function dep_00897A90(const N: AnsiString; A, B: Integer): AnsiString;
  procedure dep_008960F4(L: TL; const N: AnsiString; Z: Integer);
end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TCo;
  function dep_0083959C(P: TN): Boolean;
  function sub_008454A8(P: TN): Boolean;
end;
implementation
procedure TCo.dep_00425D38; begin end;
procedure TCo.dep_00849414(S: Integer); begin end;
function TCo.dep_0084935C: TR; begin Result := nil; end;
function TN.dep_00895E58(var S: Integer; const N: AnsiString): Boolean; begin Result := False; end;
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TN.dep_00896A8C(const N: AnsiString; D: Integer): Integer; begin Result := 0; end;
function TN.dep_008967B4(const N: AnsiString; D: Boolean): Boolean; begin Result := False; end;
function TN.dep_00897A90(const N: AnsiString; A, B: Integer): AnsiString; begin end;
procedure TN.dep_008960F4(L: TL; const N: AnsiString; Z: Integer); begin end;
function TX.dep_0083959C(P: TN): Boolean; begin Result := False; end;
function TX.sub_008454A8(P: TN): Boolean;
var S: Integer; I: Integer; N: TN; R: TR;
begin
  Result := False;
  if dep_0083959C(P) then
  begin
    FC.dep_00425D38;
    if P.dep_00895E58(S, 'DefaultCmd') then
      FC.dep_00849414(S);
    N := P.dep_008959F8('Cmd');
    if N <> nil then
      for I := 0 to N.dep_008959B0 - 1 do
      begin
        P := N.dep_00895D5C(I);
        R := FC.dep_0084935C;
        R.FC := P.dep_00896BAC('Name', R.FC);
        R.F10 := P.dep_00896A8C('ID', R.F10);
        R.F14 := P.dep_00896BAC('ButtonName', R.F14);
        R.F18 := P.dep_008967B4('Enable', R.F18);
        R.F19 := P.dep_008967B4('Visible', R.F19);
        R.F1A := P.dep_008967B4('NeedTargetArrowLine', R.F1A);
        R.F1B := P.dep_008967B4('NeedTargetStretchLine', R.F1B);
        R.F1C := P.dep_008967B4('NeedTargetUnit', R.F1C);
        R.F1D := P.dep_008967B4('NeedTargetPlayableUnit', R.F1D);
        R.F1E := P.dep_008967B4('NeedTargetFriendUnit', R.F1E);
        R.F1F := P.dep_008967B4('NeedTargetEnemyUnit', R.F1F);
        R.F20 := P.dep_008967B4('NeedTargetTerrain', R.F20);
        R.F21 := P.dep_008967B4('NeedTargetWater', R.F21);
        R.F22 := P.dep_008967B4('NeedTargetSky', R.F22);
        R.F30 := P.dep_00896A8C('ParentIndex', R.F30);
        R.F34 := P.dep_00896A8C('Priority', R.F34);
        R.F38 := P.dep_008967B4('HasChildren', R.F38);
        R.F44 := P.dep_00896BAC('HotKey', R.F44);
        R.F48 := P.dep_00896BAC('StateName', R.F48);
        R.F4C := P.dep_008967B4('StateRun', R.F4C);
        R.F3C := P.dep_00897A90('Hint', 0, 1);
        R.F40 := P.dep_00897A90('Description', 0, 1);
        R.F24.vClear;
        N.dep_008960F4(R.F24, 'NeedTargetClassificationUnits', 0);
        R.F28.vClear;
        N.dep_008960F4(R.F28, 'NeedTargetBaseNameUnits', 0);
        R.F2C.vClear;
        N.dep_008960F4(R.F2C, 'NeedChildrenBaseNameUnits', 0);
      end;
    Result := True;
  end;
end;
end.

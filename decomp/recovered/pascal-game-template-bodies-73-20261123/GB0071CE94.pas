unit GB0071CE94;
interface
type
TN = class(TObject)
  function dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString;
  function dep_00896A8C(const Name: AnsiString; Def: Integer): Integer;
  function dep_00896B1C(const Name: AnsiString; Def: Single): Single;
  function dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean;
end;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(A: TN);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TD008986C0C = class of TD008986C0;
TX50 = class(TObject)
  procedure dep_0072D9C8(const S: AnsiString);
end;
TX5C = class(TObject)
  procedure dep_0072B0B0(const S: AnsiString);
end;
TX4 = class(TObject)
  Pad0: array[4..$4F] of Byte;
  F50: TX50;
  Pad1: array[$54..$5B] of Byte;
  F5C: TX5C;
end;
TV = class(TObject)
  F4: TX4;
  F8: Integer;
  PadC: array[$C..$F] of Byte;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: AnsiString;
  F30: AnsiString;
  F34: AnsiString;
  F38: AnsiString;
  F3C: AnsiString;
  F40: AnsiString;
  F44: AnsiString;
  F48: AnsiString;
  F4C: Boolean;
  Pad4D: array[$4D..$4F] of Byte;
  F50: Single;
  F54: AnsiString;
  procedure sub_0071CE94(A: TN);
end;
var dep_00894E68: TD008986C0C;
implementation
function TN.dep_00896BAC(const Name: AnsiString; const Def: AnsiString): AnsiString; begin Result := ''; end;
function TN.dep_00896A8C(const Name: AnsiString; Def: Integer): Integer; begin Result := 0; end;
function TN.dep_00896B1C(const Name: AnsiString; Def: Single): Single; begin Result := 0; end;
function TN.dep_008967B4(const Name: AnsiString; Def: Boolean): Boolean; begin Result := False; end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(A: TN); begin end;
function TD008986C0.dep_0089909C: Integer; begin Result := 0; end;
function TD008986C0.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TX50.dep_0072D9C8(const S: AnsiString); begin end;
procedure TX5C.dep_0072B0B0(const S: AnsiString); begin end;
procedure TV.sub_0071CE94(A: TN);
var Doc: TD008986C0; I: Integer;
begin
  Doc := dep_00894E68.dep_008986C0;
  Doc.dep_0089917C(A);
  for I := 0 to Doc.dep_0089909C - 1 do begin
    A := Doc.dep_008990A4(I);
    if A <> nil then begin
        F8 := A.dep_00896A8C('Size', 0);
        F10 := A.dep_00896B1C('Sharpness', 0);
        F14 := A.dep_00896B1C('TileChangeFactor', 0);
        F18 := A.dep_00896B1C('FrequencyFactor', 0);
        F1C := A.dep_00896A8C('CellsResolution', 0);
        F20 := A.dep_00896A8C('FailStandCount', 0);
        F24 := A.dep_00896A8C('DefaultMapSize', 0);
        F28 := A.dep_00896A8C('TileSmoothPasses', 0);
        F2C := A.dep_00896BAC('TileSmoothListFileName', '');
        F30 := A.dep_00896BAC('CastlesFileName', '');
        F34 := A.dep_00896BAC('PatternPlayerName', '');
        F38 := A.dep_00896BAC('PatternPlayerRace', '');
        F3C := A.dep_00896BAC('CastlePlayerName', '');
        F40 := A.dep_00896BAC('CastlePlayerRace', '');
        F44 := A.dep_00896BAC('CastlePatternsPlayerName', '');
        F48 := A.dep_00896BAC('CastlePatternsPlayerRace', '');
        F4C := A.dep_008967B4('AddCastles', False);
        F50 := A.dep_00896B1C('CastlePlateauFactor', 0);
        F54 := A.dep_00896BAC('CastleType', '');
        F4.F50.dep_0072D9C8(F2C);
        F4.F5C.dep_0072B0B0(F30);
    end;
  end;
  Doc.Free;
end;
end.

unit GB006CFC40;
interface
type
TW1 = class(TObject)
  F4, F8, FC, F10, F14, F18, F1C, F20, F24, F28, F2C, F30, F34, F38, F3C, F40: Single;
  Pad0: array[$44..$63] of Byte;
  F64, F68, F6C, F70: Single;
end;
TV = class(TObject)
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW1;
  function dep_006CD708: TW1;
  function dep_006CD744: TW1;
  procedure sub_006CFC40(const Name: AnsiString; var A, B, C, D: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function TV.dep_006D2B5C: Integer; begin Result := 0; end;
function TV.dep_006D2AF0(I: Integer): TW1; begin Result := nil; end;
function TV.dep_006CD708: TW1; begin Result := nil; end;
function TV.dep_006CD744: TW1; begin Result := nil; end;
procedure TV.sub_006CFC40(const Name: AnsiString; var A, B, C, D: Single);
var I: Integer; S1, S2: AnsiString; O: TW1;
begin
  A := 0;
  B := 0;
  C := 0;
  D := 0;
  if dep_0040BE30(Name, 'CurrColor') and (dep_006CD708 <> nil) then begin
    A := dep_006CD708.F64; B := dep_006CD708.F68; C := dep_006CD708.F6C; D := dep_006CD708.F70;
  end else if dep_0040BE30(Name, 'NextColor') and (dep_006CD744 <> nil) then begin
    A := dep_006CD744.F64; B := dep_006CD744.F68; C := dep_006CD744.F6C; D := dep_006CD744.F70;
  end else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then begin
        if dep_0040BE30(S1, 'Ambient') then begin
          A := O.F4; B := O.F8; C := O.FC; D := O.F10;
        end else if dep_0040BE30(S1, 'Diffuse') then begin
          A := O.F14; B := O.F18; C := O.F1C; D := O.F20;
        end else if dep_0040BE30(S1, 'Emission') then begin
          A := O.F24; B := O.F28; C := O.F2C; D := O.F30;
        end else if dep_0040BE30(S1, 'Specular') then begin
          A := O.F34; B := O.F38; C := O.F3C; D := O.F40;
        end else if dep_0040BE30(S1, 'Color') then begin
          A := O.F64; B := O.F68; C := O.F6C; D := O.F70;
        end;
      end;
    end;
  end;
end;
end.

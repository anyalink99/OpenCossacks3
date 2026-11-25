unit GB006CEB84;
interface
type
TW1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Single;
  Pad1: array[0..43] of Byte;
  F74: Single;
  F78: Single;
  F7C: Single;
end;
TV006CEB84 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[0..51] of Byte;
  F4C: Single;
  F50: Single;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW1;
  procedure sub_006CEB84(const Name: AnsiString; Value: Single);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TV006CEB84.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CEB84.dep_006D2AF0(I: Integer): TW1;
begin Result := nil; end;
procedure TV006CEB84.sub_006CEB84(const Name: AnsiString; Value: Single);
var S1, S2: AnsiString; I: Integer; O: TW1;
begin
  if dep_0040BE30(Name, 'DeltaTime') then F10 := Value
  else if dep_0040BE30(Name, 'DeltaSleep') then F14 := Value
  else if dep_0040BE30(Name, 'TexScrollTime') then F4C := Value
  else if dep_0040BE30(Name, 'TexScrollDelta') then F50 := Value
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then begin
        if dep_0040BE30(S1, 'AlphaChannel') then O.F44 := Value
        else if dep_0040BE30(S1, 'Time') then O.F74 := Value
        else if dep_0040BE30(S1, 'Power') then O.F78 := Value
        else if dep_0040BE30(S1, 'Sleep') then O.F7C := Value;
      end;
    end;
  end;
end;
end.

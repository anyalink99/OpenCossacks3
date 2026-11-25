unit GB006CFA58;
interface
type
TW1 = class;
TV006CFA58 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
  F14: Single;
  Pad1: array[0..$33] of Byte;
  F4C: Single;
  F50: Single;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW1;
  function sub_006CFA58(const Name: AnsiString): Single;
end;
TW1 = class(TObject)
  Pad0: array[0..$3F] of Byte;
  F44: Single;
  Pad1: array[0..$2B] of Byte;
  F74: Single;
  F78: Single;
  F7C: Single;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TV006CFA58.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CFA58.dep_006D2AF0(I: Integer): TW1;
begin Result := nil; end;
function TV006CFA58.sub_006CFA58(const Name: AnsiString): Single;
var I: Integer; S1, S2: AnsiString; O: TW1;
begin
  Result := 0;
  if dep_0040BE30(Name, 'DeltaTime') then Result := F10
  else if dep_0040BE30(Name, 'DeltaSleep') then Result := F14
  else if dep_0040BE30(Name, 'TexScrollTime') then Result := F4C
  else if dep_0040BE30(Name, 'TexScrollDelta') then Result := F50
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then begin
        if dep_0040BE30(S1, 'AlphaChannel') then Result := O.F44
        else if dep_0040BE30(S1, 'Time') then Result := O.F74
        else if dep_0040BE30(S1, 'Power') then Result := O.F78
        else if dep_0040BE30(S1, 'Sleep') then Result := O.F7C;
      end;
    end;
  end;
end;
end.

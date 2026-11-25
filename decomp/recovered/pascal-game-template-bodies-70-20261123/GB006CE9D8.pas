unit GB006CE9D8;
interface
type
TW006CE9D8_1 = class;
TV006CE9D8 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: Integer;
  Pad2: array[0..55] of Byte;
  F64: Integer;
  procedure dep_006D2B38(V: Integer);
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW006CE9D8_1;
  procedure sub_006CE9D8(const Name: AnsiString; Value: Integer);
end;
TW006CE9D8_1 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
procedure TV006CE9D8.dep_006D2B38(V: Integer);
begin end;
function TV006CE9D8.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CE9D8.dep_006D2AF0(I: Integer): TW006CE9D8_1;
begin Result := nil; end;
procedure TV006CE9D8.sub_006CE9D8(const Name: AnsiString; Value: Integer);
var S1, S2: AnsiString; I: Integer; O: TW006CE9D8_1;
begin
  if dep_0040BE30(Name, 'Delete') then dep_006D2B38(Value)
  else if dep_0040BE30(Name, 'ShaderID') then F20 := Value
  else if dep_0040BE30(Name, 'BlendingMode') then F24 := Value
  else if dep_0040BE30(Name, 'FaceCulling') then F25 := Value
  else if dep_0040BE30(Name, 'CurrIndex') then F28 := Value
  else if dep_0040BE30(Name, 'OnReachedObject') then F64 := Value
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then
        if dep_0040BE30(S1, 'Shininess') then O.F48 := Value;
    end;
  end;
end;
end.

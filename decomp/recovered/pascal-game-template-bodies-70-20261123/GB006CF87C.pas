unit GB006CF87C;
interface
type
TW1 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
end;
TV006CF87C = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: Integer;
  Pad2: array[0..55] of Byte;
  F64: Integer;
  function dep_006D2B5C: Integer;
  function dep_006D2AF0(I: Integer): TW1;
  function dep_006CD6BC: Integer;
  function sub_006CF87C(const Name: AnsiString): Integer;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
begin Result := 0; end;
function TV006CF87C.dep_006D2B5C: Integer;
begin Result := 0; end;
function TV006CF87C.dep_006D2AF0(I: Integer): TW1;
begin Result := nil; end;
function TV006CF87C.dep_006CD6BC: Integer;
begin Result := 0; end;
function TV006CF87C.sub_006CF87C(const Name: AnsiString): Integer;
var S1, S2: AnsiString; I: Integer; O: TW1;
begin
  Result := 0;
  if dep_0040BE30(Name, 'Count') then Result := dep_006D2B5C
  else if dep_0040BE30(Name, 'ShaderID') then Result := F20
  else if dep_0040BE30(Name, 'BlendingMode') then Result := F24
  else if dep_0040BE30(Name, 'FaceCulling') then Result := F25
  else if dep_0040BE30(Name, 'CurrIndex') then Result := F28
  else if dep_0040BE30(Name, 'NextIndex') then Result := dep_006CD6BC
  else if dep_0040BE30(Name, 'OnReachedObject') then Result := F64
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_006D2B5C) then begin
      O := dep_006D2AF0(I);
      if O <> nil then
        if dep_0040BE30(S1, 'Shininess') then Result := O.F48;
    end;
  end;
end;
end.

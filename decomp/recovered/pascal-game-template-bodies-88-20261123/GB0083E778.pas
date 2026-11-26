unit GB0083E778;
interface
type
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_008960F4(V: Integer; const N: AnsiString; D: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..6] of Byte;
  F18: Boolean;
  Pad2: array[0..2] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  function dep_008394E8(P: TR): Boolean;
  function dep_0083E724: Integer;
  function sub_0083E778(P: TR): Boolean;
end;
implementation
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TR.dep_008960F4(V: Integer; const N: AnsiString; D: Integer); begin end;
function TX.dep_008394E8(P: TR): Boolean; begin Result := False; end;
function TX.dep_0083E724: Integer; begin Result := 0; end;
function TX.sub_0083E778(P: TR): Boolean;
begin
  Result := False;
  if dep_008394E8(P) then begin
    P.dep_00895F6C(FC, 'DefaultMaterialName');
    P.dep_00895DFC(F10, 'RandomMaterialName');
    P.dep_008960F4(dep_0083E724, 'UseableMaterials', 0);
    P.dep_00895DFC(F18, 'UseSeasonMaterial');
    P.dep_008960F4(F1C, 'UseableSummerMaterials', 0);
    P.dep_008960F4(F20, 'UseableAutumnMaterials', 0);
    P.dep_008960F4(F24, 'UseableWinterMaterials', 0);
    P.dep_008960F4(F28, 'UseableSpringMaterials', 0);
    Result := True;
  end;
end;
end.

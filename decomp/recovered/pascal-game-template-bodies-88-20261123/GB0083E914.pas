unit GB0083E914;
interface
type
TLst = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure v2; virtual;
  procedure v3; virtual;
  procedure v4; virtual;
  procedure v5; virtual;
  procedure v6; virtual;
  procedure v7; virtual;
  procedure v8; virtual;
  procedure v9; virtual;
  procedure v10; virtual;
  procedure v11; virtual;
  procedure v12; virtual;
  procedure v13; virtual;
  procedure v14; virtual;
  procedure v15; virtual;
  procedure v16; virtual;
  procedure V44; virtual;
end;
TR = class(TObject)
  procedure dep_00895F6C(var S: AnsiString; const N: AnsiString);
  procedure dep_00895DFC(var B: Boolean; const N: AnsiString);
  procedure dep_008960F4(V: TLst; const N: AnsiString; D: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Boolean;
  Pad1: array[0..6] of Byte;
  F18: Boolean;
  Pad2: array[0..2] of Byte;
  F1C: TLst;
  F20: TLst;
  F24: TLst;
  F28: TLst;
  function dep_0083959C(P: TR): Boolean;
  function dep_0083E724: TLst;
  function sub_0083E914(P: TR): Boolean;
end;
implementation
procedure TLst.v0; begin end;
procedure TLst.v1; begin end;
procedure TLst.v2; begin end;
procedure TLst.v3; begin end;
procedure TLst.v4; begin end;
procedure TLst.v5; begin end;
procedure TLst.v6; begin end;
procedure TLst.v7; begin end;
procedure TLst.v8; begin end;
procedure TLst.v9; begin end;
procedure TLst.v10; begin end;
procedure TLst.v11; begin end;
procedure TLst.v12; begin end;
procedure TLst.v13; begin end;
procedure TLst.v14; begin end;
procedure TLst.v15; begin end;
procedure TLst.v16; begin end;
procedure TLst.V44; begin end;
procedure TR.dep_00895F6C(var S: AnsiString; const N: AnsiString); begin end;
procedure TR.dep_00895DFC(var B: Boolean; const N: AnsiString); begin end;
procedure TR.dep_008960F4(V: TLst; const N: AnsiString; D: Integer); begin end;
function TX.dep_0083959C(P: TR): Boolean; begin Result := False; end;
function TX.dep_0083E724: TLst; begin Result := nil; end;
function TX.sub_0083E914(P: TR): Boolean;
begin
  Result := False;
  if dep_0083959C(P) then begin
    dep_0083E724.V44;
    F1C.V44;
    F20.V44;
    F24.V44;
    F28.V44;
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

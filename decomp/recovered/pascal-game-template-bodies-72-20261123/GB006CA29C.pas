unit GB006CA29C;
interface
type
TX = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Boolean;
  Pad1: array[0..18] of Byte;
  F20: Boolean;
  F21: Boolean;
  F22: Boolean;
  F23: Boolean;
  F24: Boolean;
  F25: Boolean;
  F26: Boolean;
  F27: Boolean;
  F28: Boolean;
  F29: Boolean;
  Pad2: array[0..33] of Byte;
  F4C: Boolean;
  Pad3: array[0..18] of Byte;
  F60: Boolean;
  F61: Boolean;
  F62: Boolean;
  F63: Boolean;
  F64: Boolean;
  F65: Boolean;
  function sub_006CA29C(const N: AnsiString): Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TX.sub_006CA29C(const N: AnsiString): Boolean;
begin
  if dep_0040BE30(N, 'InEnabled') then Result := F28
  else if dep_0040BE30(N, 'OutEnabled') then Result := F29
  else if dep_0040BE30(N, 'ZWrite') or dep_0040BE30(N, 'UseZWrite') then Result := F60
  else if dep_0040BE30(N, 'UseBlend') then Result := F61
  else if dep_0040BE30(N, 'UseAlpha') then Result := F62
  else if dep_0040BE30(N, 'UseColor') then Result := F63
  else if dep_0040BE30(N, 'UseCull') then Result := F64
  else if dep_0040BE30(N, 'IgnoreFrameBlend') then Result := F4C
  else if dep_0040BE30(N, 'RenderDeferred') or dep_0040BE30(N, 'Deferred') then Result := FC
  else if dep_0040BE30(N, 'OnInEndReachedDisable') then Result := F20
  else if dep_0040BE30(N, 'OnInEndReachedFreeEffect') then Result := F21
  else if dep_0040BE30(N, 'OnInEndReachedFreeOwner') then Result := F22
  else if dep_0040BE30(N, 'OnOutEndReachedDisable') then Result := F23
  else if dep_0040BE30(N, 'OnOutEndReachedFreeEffect') then Result := F24
  else if dep_0040BE30(N, 'OnOutEndReachedFreeOwner') then Result := F25
  else if dep_0040BE30(N, 'OnInEndReachedInvisible') then Result := F26
  else if dep_0040BE30(N, 'OnOutEndReachedInvisible') then Result := F27
  else if dep_0040BE30(N, 'UseOwnerAlpha') then Result := F65
  else Result := False;
end;
end.

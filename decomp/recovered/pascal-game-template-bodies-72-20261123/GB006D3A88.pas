unit GB006D3A88;
interface
type
TV006D3A88 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  F0C: Boolean;
  Pad1: array[0..$10-$D-1] of Byte;
  F10: Boolean;
  Pad2: array[0..$76-$11-1] of Byte;
  F76: Boolean;
  F77: Boolean;
  F78: Boolean;
  F79: Boolean;
  F7A: Boolean;
  F7B: Boolean;
  F7C: Boolean;
  F7D: Boolean;
  F7E: Boolean;
  F7F: Boolean;
  F80: Boolean;
  F81: Boolean;
  F82: Boolean;
  F83: Boolean;
  function sub_006D3A88(const Name: AnsiString): Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function TV006D3A88.sub_006D3A88(const Name: AnsiString): Boolean;
begin
  if dep_0040BE30(Name, 'Multitexture') then
    Result := F10
  else if dep_0040BE30(Name, 'UseAmbient') then
    Result := F76
  else if dep_0040BE30(Name, 'UseDiffuse') then
    Result := F77
  else if dep_0040BE30(Name, 'UseEmission') then
    Result := F78
  else if dep_0040BE30(Name, 'UseSpecular') then
    Result := F79
  else if dep_0040BE30(Name, 'UseAlphaChannel') then
    Result := F7A
  else if dep_0040BE30(Name, 'UseShininess') then
    Result := F7B
  else if dep_0040BE30(Name, 'UseBlendMode') then
    Result := F7C
  else if dep_0040BE30(Name, 'UseColor') then
    Result := F7D
  else if dep_0040BE30(Name, 'UseJustColorIfNoLight') then
    Result := F7E
  else if dep_0040BE30(Name, 'UseFrontFace') then
    Result := F7F
  else if dep_0040BE30(Name, 'UseBackFace') then
    Result := F80
  else if dep_0040BE30(Name, 'UseIgnoreFog') then
    Result := F81
  else if dep_0040BE30(Name, 'UseNoLighting') then
    Result := F82
  else if dep_0040BE30(Name, 'UseCullFace') then
    Result := F83
  else if dep_0040BE30(Name, 'RenderDeferred') or dep_0040BE30(Name, 'Deferred') then
    Result := F0C
  else
    Result := False;
end;
end.

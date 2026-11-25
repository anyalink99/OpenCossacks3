unit GB00803FE4;
interface
type
TW = class(TObject)
  Pad0: array[0..203] of Byte;
  FD0: Boolean;
  Pad1: array[0..56106] of Byte;
  FDBFC: Boolean;
  FDBFD: Boolean;
  FDBFE: Boolean;
  FDBFF: Boolean;
  FDC00: Boolean;
  FDC01: Boolean;
  Pad2: array[0..17] of Byte;
  FDC14: Boolean;
  FDC15: Boolean;
  FDC16: Boolean;
end;
TV00803FE4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW;
  function sub_00803FE4(const Name: AnsiString): Boolean;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
implementation
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
begin Result := False; end;
function TV00803FE4.sub_00803FE4(const Name: AnsiString): Boolean;
begin
  if dep_0040BE30(Name, 'AlphaFade') then Result := F14.FD0
  else if dep_0040BE30(Name, 'Enabled') then Result := F14.FDBFC
  else if dep_0040BE30(Name, 'ZWrite') then Result := F14.FDBFD
  else if dep_0040BE30(Name, 'ZTest') then Result := F14.FDBFE
  else if dep_0040BE30(Name, 'UVRepeat') then Result := F14.FDBFF
  else if dep_0040BE30(Name, 'Finish') then Result := F14.FDC00
  else if dep_0040BE30(Name, 'UseDiff') then Result := F14.FDC01
  else if dep_0040BE30(Name, 'UseTLF') then Result := F14.FDC14
  else if dep_0040BE30(Name, 'UseAnim') then Result := F14.FDC15
  else if dep_0040BE30(Name, 'AnimIgnoreBlend') then Result := F14.FDC16
  else Result := False;
end;
end.

library Carrier;

uses
  XObjectGroups,
  XBits,
  XZones,
  XTileGroups,
  XGenMap,
  ColorGrd,
  frmClimaticZones,
  frmMapGenerator,
  OSWProduct,
  Direct3D9,
  steamwraptypes,
  frmDateTime;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := Pointer(ClimaticZoneNames[Index]);
end;

exports
  Keep;

begin
end.

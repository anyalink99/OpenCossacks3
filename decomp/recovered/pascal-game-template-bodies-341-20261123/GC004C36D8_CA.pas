unit GC004C36D8_CA;
{ _Unit85: the path helper the OSWApplicationFileIO implementation uses (bound by address; called by 0x4C322C,
  0x4C32FC and ScanPaks 0x4C3A4C of this unit) }
interface
function dep_004A17E8(const Path: string): string;
implementation
function dep_004A17E8(const Path: string): string; begin Result := Path; end;
end.

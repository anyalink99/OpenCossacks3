unit GB004175D4;
interface
type
TD00410ECC = class(TObject)
  constructor dep_00410ECC(R: Pointer; const Args: array of const);
end;
TD00410ECCC = class of TD00410ECC;
var
  dep_0040B590: TD00410ECCC;
  dep_008FC0A4: Pointer;
procedure sub_004175D4(const S: AnsiString);
implementation
constructor TD00410ECC.dep_00410ECC(R: Pointer; const Args: array of const); begin end;
procedure sub_004175D4(const S: AnsiString);
begin
  raise dep_0040B590.dep_00410ECC(dep_008FC0A4, [S]);
end;
end.

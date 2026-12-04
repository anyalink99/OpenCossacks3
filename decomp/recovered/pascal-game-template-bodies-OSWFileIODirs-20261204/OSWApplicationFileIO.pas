unit OSWApplicationFileIO;
{$G+}
//keep ["TC0089C04C","TC00892324"]
interface
uses Classes, GC004C37DC;
type
TC0089C04C = class(TObject)
  constructor dep_0089CD54;
end;
TC00892324 = class(TObject)
  constructor dep_008933D8(const A, B: string);
end;
TOSWApplicationFileIO = class(TComponent)
public
  F30: TC00892324;
  F34: TC00892324;
  F38: TC0089C04C;
  F3C: string;
  procedure V30; virtual;
  constructor Create(AOwner: TComponent); override;
end;
const
  { identifiers not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The mods and dlcs directories and their ini files read by the file-IO manager constructor. }
  ModsDirectory: string = 'mods';
  ModsIniFile: string = 'mods.ini';
  DlcsDirectory: string = 'dlcs';
  DlcsIniFile: string = 'dlcs.ini';
var
  dep_008F4D44: TOSWApplicationFileIO;
  dep_008F4D48: TOSWApplicationFileIO;
implementation
constructor TC0089C04C.dep_0089CD54; begin end;
constructor TC00892324.dep_008933D8(const A, B: string); begin end;
procedure TOSWApplicationFileIO.V30; begin end;
constructor TOSWApplicationFileIO.Create(AOwner: TComponent);
begin
  F3C := '';
  dep_008FF8AB := ',';
  dep_008F4D44 := Self;
  inherited Create(AOwner);
  if dep_008F4D48 <> nil then dep_008F4D48.V30;
  dep_008F4D48 := Self;
  F38 := TC0089C04C.dep_0089CD54;
  F30 := TC00892324.dep_008933D8(DlcsDirectory, DlcsDirectory + '\' + DlcsIniFile);
  F34 := TC00892324.dep_008933D8(ModsDirectory, ModsDirectory + '\' + ModsIniFile);
end;
end.

unit GC008EE5B8;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TApp = class(TObject)
  Pad0: array[0..$2B] of Byte;
  F30: Integer;
  procedure dep_0047C6C8;
  procedure dep_0047C3D4(const S: string);
  function dep_0047C388: string;
  function dep_0047CF44: string;
end;
TScr = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
T34 = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
end;
T4D44 = class(TObject)
  Pad0: array[0..$2F] of Byte;
  F34: T34;
end;
var dep_00900034: TApp; dep_00900038: TScr; dep_008F4D44: T4D44; dep_008F590C: TV4;
implementation
procedure TApp.dep_0047C6C8; begin end;
procedure TApp.dep_0047C3D4(const S: string); begin end;
function TApp.dep_0047C388: string; begin end;
function TApp.dep_0047CF44: string; begin end;
function TScr.dep_0047A1D0: Integer; begin end;
function TScr.dep_0047A1C4: Integer; begin end;
end.

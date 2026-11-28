unit GB00812A54;
interface
type
TXHeightFieldSector = class(TObject) end;
TP00812A54 = class(TObject)
  destructor Destroy; override;
end;
TX = class(TP00812A54)
  Pad: array[0..$12C-5] of Byte;
  F12C: TObject;
  F130: array of array of TXHeightFieldSector;
  Pad1: array[0..$140-$134-1] of Byte;
  F140: array of array of Smallint;
  F144: array of array of Shortint;
  Pad2: array[0..$16C-$148-1] of Byte;
  F16C: TObject;
  F170: TObject;
  procedure dep_008127D8;
  procedure dep_008185F0;
  destructor Destroy; override;
end;
implementation
destructor TP00812A54.Destroy; begin end;
procedure TX.dep_008127D8; begin end;
procedure TX.dep_008185F0; begin end;
destructor TX.Destroy;
begin
  dep_008127D8;
  dep_008185F0;
  F130 := nil;
  F140 := nil;
  F144 := nil;
  F12C.Free;
  F16C.Destroy;
  F170.Destroy;
  inherited Destroy;
end;
end.

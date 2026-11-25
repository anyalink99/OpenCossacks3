//binds {"GB007066F8.TP007066F8.Destroy": 5459520}
unit GB007066F8;
interface
type
TP007066F8 = class(TObject)
  destructor Destroy; override;
end;
TV007066F8 = class(TP007066F8)
  Pad0: array[0..$54-$4-1] of Byte;
  F54: TObject;
  F58: TObject;
  F5C: TObject;
  F60: TObject;
  F64: TObject;
  F68: TObject;
  Pad1: array[0..$70-$6C-1] of Byte;
  F70: TObject;
  F74: Pointer;
  F78: TObject;
  F7C: TObject;
  F80: TObject;
  F84: TObject;
  F88: TObject;
  F8C: TObject;
  Pad2: array[0..$94-$90-1] of Byte;
  F94: TObject;
  F98: TObject;
  F9C: TObject;
  FA0: TObject;
  FA4: TObject;
  procedure dep_0070AE88;
  procedure dep_0070DB20;
  procedure dep_00709710(P: Pointer);
  procedure dep_00705D10;
  procedure dep_00705C3C;
  destructor Destroy; override;
end;
var dep_00905134: Pointer;
procedure dep_00412B18(var Obj);
implementation
destructor TP007066F8.Destroy;
begin end;
procedure TV007066F8.dep_0070AE88; begin end;
procedure TV007066F8.dep_0070DB20; begin end;
procedure TV007066F8.dep_00709710(P: Pointer); begin end;
procedure TV007066F8.dep_00705D10; begin end;
procedure TV007066F8.dep_00705C3C; begin end;
procedure dep_00412B18(var Obj); begin end;
destructor TV007066F8.Destroy;
begin
  F74 := nil;
  if F7C <> nil then dep_00412B18(F7C);
  dep_0070AE88;
  dep_0070DB20;
  dep_00709710(nil);
  if F70 <> nil then dep_00412B18(F70);
  if F54 <> nil then dep_00412B18(F54);
  if F58 <> nil then dep_00412B18(F58);
  if F5C <> nil then dep_00412B18(F5C);
  if F60 <> nil then dep_00412B18(F60);
  if F64 <> nil then dep_00412B18(F64);
  if F78 <> nil then dep_00412B18(F78);
  if F68 <> nil then dep_00412B18(F68);
  if F94 <> nil then dep_00412B18(F94);
  if F98 <> nil then dep_00412B18(F98);
  if FA0 <> nil then dep_00412B18(FA0);
  if F9C <> nil then dep_00412B18(F9C);
  if FA4 <> nil then dep_00412B18(FA4);
  if F84 <> nil then dep_00412B18(F84);
  if F88 <> nil then dep_00412B18(F88);
  if F8C <> nil then dep_00412B18(F8C);
  if F80 <> nil then dep_00412B18(F80);
  dep_00705D10;
  dep_00705C3C;
  inherited Destroy;
  dep_00905134 := nil;
end;
end.

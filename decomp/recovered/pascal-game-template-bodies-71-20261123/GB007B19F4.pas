//binds {"GB007B19F4.TP007B19F4.Destroy": 4348456}
unit GB007B19F4;
{$G+}
interface
uses GC007B19F4;
type
TP007B19F4 = class(TObject)
  destructor Destroy; override;
end;
TW3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TObject;
end;
TV007B19F4 = class(TP007B19F4)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  F14: TObject;
  F18: TObject;
  Pad1: array[0..$38-$1C-1] of Byte;
  F38: TObject;
  Pad2: array[0..$C9-$3C-1] of Byte;
  FC9: Boolean;
  Pad3: array[0..1] of Byte;
  FCC: TObject;
  FD0: TObject;
  Pad4: array[0..$10C-$D4-1] of Byte;
  F10C: TW3;
  Pad5: array[0..$118-$110-1] of Byte;
  F118: TObject;
  F11C: TObject;
  Pad6: array[0..$17C-$120-1] of Byte;
  F17C: TObject;
  F180: TObject;
  Pad7: array[0..$190-$184-1] of Byte;
  F190: TObject;
  procedure dep_007B20D8;
  procedure dep_007B5210;
  procedure dep_007BE014(P: Pointer);
  procedure dep_007B1F20;
  destructor Destroy; override;
end;
implementation
destructor TP007B19F4.Destroy;
begin end;
procedure TV007B19F4.dep_007B20D8; begin end;
procedure TV007B19F4.dep_007B5210; begin end;
procedure TV007B19F4.dep_007BE014(P: Pointer); begin end;
procedure TV007B19F4.dep_007B1F20; begin end;
destructor TV007B19F4.Destroy;
var M: TObject;
begin
  if (dep_008FA508 <> nil) and (dep_008FA508.F68 <> nil) then begin
      dep_008FA508.F68.F130.dep_0079AEE8(Self);
      dep_008FA508.F68.dep_00742070.FA0.dep_0079AC5C(Self);
    end;
  dep_007B20D8;
  dep_007B5210;
  if FC9 then dep_007BE014(nil);
  F38.Destroy;
  dep_007B1F20;
  F10.Free;
  F18.Free;
  FCC.Destroy;
  F14.Free;
  M := F10C.F8;
  F10C.Destroy;
  M.Free;
  FD0.Destroy;
  F118.Free;
  F11C.Free;
  F17C.Free;
  F180.Free;
  F190.Free;
  inherited Destroy;
end;
end.

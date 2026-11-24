unit GB00604C28;
interface
type
TV00604C28 = class;
TW00604C28_1 = class;
TP00604C28 = class(TObject) destructor Destroy; override; end;
TV00604C28 = class(TP00604C28)
  Pad0: array[0..15] of Byte;
  F14: TW00604C28_1;
  Pad1: array[0..35] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  procedure dep_00604FD4;
  destructor Destroy; override;
end;
TW00604C28_1 = class(TObject)

end;
procedure dep_00412B18(var P0);
implementation
procedure TV00604C28.dep_00604FD4;
begin end;
procedure dep_00412B18(var P0);
begin end;
destructor TP00604C28.Destroy;
begin end;
destructor TV00604C28.Destroy;
begin
  dep_00604FD4;
  F14.Free;
  dep_00412B18(F3C);
  dep_00412B18(F40);
  dep_00412B18(F44);
  inherited Destroy;
end;
end.

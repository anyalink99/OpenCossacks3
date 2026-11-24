unit GB00879DC4;
interface
type
TV00879DC4 = class;
TW00879DC4_1 = class;
TP00879DC4 = class(TObject) destructor Destroy; override; end;
TV00879DC4 = class(TP00879DC4)
  Pad0: array[0..43] of Byte;
  F30: TW00879DC4_1;
  procedure dep_00879CC4(P0: Integer);
  procedure dep_00879C28(P0: Integer);
  procedure dep_00879C90;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW00879DC4_1 = class(TObject)

end;
implementation
procedure TV00879DC4.dep_00879CC4(P0: Integer);
begin end;
procedure TV00879DC4.dep_00879C28(P0: Integer);
begin end;
procedure TV00879DC4.dep_00879C90;
begin end;
procedure TV00879DC4.dep_00890768;
begin end;
destructor TP00879DC4.Destroy;
begin end;
destructor TV00879DC4.Destroy;
begin
  dep_00879CC4(0);
  dep_00879C28(0);
  dep_00879C90;
  dep_00890768;
  F30.Free;
  inherited Destroy;
end;
end.

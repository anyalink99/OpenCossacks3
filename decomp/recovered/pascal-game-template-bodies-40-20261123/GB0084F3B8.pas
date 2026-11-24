unit GB0084F3B8;
interface
type
TV0084F3B8 = class;
TW0084F3B8_1 = class;
TP0084F3B8 = class(TObject) destructor Destroy; override; end;
TV0084F3B8 = class(TP0084F3B8)
  Pad0: array[0..159] of Byte;
  FA4: TW0084F3B8_1;
  procedure dep_0084F5F8;
  destructor Destroy; override;
end;
TW0084F3B8_1 = class(TObject)

end;
implementation
procedure TV0084F3B8.dep_0084F5F8;
begin end;
destructor TP0084F3B8.Destroy;
begin end;
destructor TV0084F3B8.Destroy;
begin
  dep_0084F5F8;
  FA4.Free;
  inherited Destroy;
end;
end.

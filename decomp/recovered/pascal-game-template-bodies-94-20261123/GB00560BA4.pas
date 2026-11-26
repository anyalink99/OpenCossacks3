unit GB00560BA4;
interface
type TL = class(TObject) procedure dep_0055B740; end;
type
TX = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TL;
  destructor Destroy; override;
end;
implementation
procedure TL.dep_0055B740; begin end;
destructor TX.Destroy;
begin
  F60.dep_0055B740;
  F60 := nil;
  inherited Destroy;
end;
end.

unit GB005BC81CA;
interface
type
TF = class(TObject)
  destructor Destroy; override;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TF;
  procedure sub_005BC81C;
end;
implementation
destructor TF.Destroy; begin end;
procedure TX.sub_005BC81C;
begin
  if F48 <> nil then F48.Destroy;
  F48 := nil;
end;
end.

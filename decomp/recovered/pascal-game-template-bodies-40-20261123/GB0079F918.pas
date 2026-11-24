unit GB0079F918;
interface
type
TW0079F918_0 = class;
TV0079F918 = class;
TW0079F918_0 = class(TObject)

end;
TP0079F918 = class(TObject) destructor Destroy; override; end;
TV0079F918 = class(TP0079F918)
  Pad0: array[0..67] of Byte;
  F48: TW0079F918_0;
  destructor Destroy; override;
end;
implementation
destructor TP0079F918.Destroy;
begin end;
destructor TV0079F918.Destroy;
begin
  F48.Destroy;
  inherited Destroy;
end;
end.

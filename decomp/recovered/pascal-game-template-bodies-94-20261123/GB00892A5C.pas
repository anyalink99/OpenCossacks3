unit GB00892A5C;
interface
type
TX = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TObject;
  procedure dep_00893024;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00893024; begin end;
destructor TX.Destroy;
begin
  dep_00893024;
  F18.Free;
  inherited Destroy;
end;
end.

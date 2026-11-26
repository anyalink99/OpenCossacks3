unit GB0059B724;
interface
type
TR24 = record A: array[0..5] of Integer; end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: array of array of TR24;
  F14: array of array of Single;
  procedure dep_0059CA0C;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0059CA0C; begin end;
destructor TX.Destroy;
begin
  dep_0059CA0C;
  SetLength(F10, 0);
  SetLength(F14, 0);
  inherited Destroy;
end;
end.

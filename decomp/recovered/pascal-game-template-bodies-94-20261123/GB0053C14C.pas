unit GB0053C14C;
interface
type
TX = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: TObject;
  procedure dep_0053C244;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0053C244; begin end;
destructor TX.Destroy;
begin
  dep_0053C244;
  F8.Free;
  inherited;
end;
end.

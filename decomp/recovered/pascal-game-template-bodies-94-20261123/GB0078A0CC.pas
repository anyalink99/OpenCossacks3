unit GB0078A0CC;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  F4: TK;
  Pad0: array[0..$4-1] of Byte;
  FC: TK;
  procedure dep_0078A368;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_0078A368; begin end;
destructor TX.Destroy;
begin
  dep_0078A368;
  F4.Destroy;
  FC.Destroy;
  inherited;
end;
end.

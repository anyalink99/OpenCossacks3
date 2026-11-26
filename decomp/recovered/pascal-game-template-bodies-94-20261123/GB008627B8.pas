unit GB008627B8;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$10-1] of Byte;
  F14: TK;
  F18: TK;
  procedure dep_008628BC;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_008628BC; begin end;
destructor TX.Destroy;
begin
  dep_008628BC;
  F18.Free;
  F14.Free;
  inherited;
end;
end.

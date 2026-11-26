unit GB007621C8;
interface
type
TK = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$3C-1] of Byte;
  F40: TK;
  F44: TK;
  procedure dep_00762110;
  procedure dep_00762130(P: Pointer);
  destructor Destroy; override;
end;
implementation
procedure TX.dep_00762110; begin end;
procedure TX.dep_00762130(P: Pointer); begin end;
destructor TX.Destroy;
begin
  dep_00762110;
  dep_00762130(nil);
  F40.Free;
  F44.Free;
  inherited;
end;
end.

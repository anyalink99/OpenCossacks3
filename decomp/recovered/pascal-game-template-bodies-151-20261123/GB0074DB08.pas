unit GB0074DB08;
interface
type
TY = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TY;
  procedure sub_0074DB08;
end;
procedure dep_0085086C(A, B: TY);
implementation
procedure dep_0085086C(A, B: TY); begin end;
procedure TX.sub_0074DB08;
begin
  dep_0085086C(F2C, F2C);
end;
end.

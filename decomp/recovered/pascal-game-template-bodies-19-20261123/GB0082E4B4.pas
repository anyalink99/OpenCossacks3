unit GB0082E4B4;
interface
type
TV0082E4B4 = class;
TP0082E4B4 = class(TObject) constructor Create; end;
TV0082E4B4 = class(TP0082E4B4)
  Pad0: array[0..19] of Byte;
  F18: Byte;
  Pad1: array[0..10] of Byte;
  F24: Integer;
  F28: Integer;
  procedure dep_0082E5DC(P0: Integer);
  procedure dep_0082E5E8(P0: Integer);
  constructor Create;
end;
implementation
procedure TV0082E4B4.dep_0082E5DC(P0: Integer);
begin end;
procedure TV0082E4B4.dep_0082E5E8(P0: Integer);
begin end;
constructor TP0082E4B4.Create;
begin end;
constructor TV0082E4B4.Create;
begin
  inherited Create;
  F24 := -1;
  dep_0082E5DC(0);
  dep_0082E5E8(0);
  F28 := 0;
  F18 := 0;
end;
end.

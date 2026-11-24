unit GB006D80F4;
interface
type
TV006D80F4 = class;
TP006D80F4 = class(TObject) constructor Create; end;
TV006D80F4 = class(TP006D80F4)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  constructor Create;
end;
implementation
constructor TP006D80F4.Create;
begin end;
constructor TV006D80F4.Create;
begin
  F18 := 1;
  F14 := -1;
  F10 := 0;
  inherited Create;
end;
end.

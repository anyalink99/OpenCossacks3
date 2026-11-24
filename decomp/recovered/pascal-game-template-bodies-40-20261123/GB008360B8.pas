unit GB008360B8;
interface
type
TV008360B8 = class;
TW008360B8_1 = class;
TV008360B8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..2] of Byte;
  FC: TW008360B8_1;
  destructor Destroy; override;
end;
TW008360B8_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW008360B8_1.dep_0089E1B4;
begin end;
destructor TV008360B8.Destroy;
begin
  F8 := 1;
  FC.dep_0089E1B4;
end;
end.

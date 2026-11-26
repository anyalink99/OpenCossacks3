unit GB008772B4;
{$G+}
interface
uses GC008772B4;
type
TD004E9988 = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const R: TVec4);
end;
TD004E9988C = class of TD004E9988;
TP008772B4 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV008772B4 = class(TP008772B4)
  Pad0: array[0..$A8-5] of Byte;
  FA8: TD004E9988;
  FAC: Word;
  Pad1: array[0..1] of Byte;
  FB0: Single;
  FB4: Boolean;
  constructor Create(AOwner: TObject);
end;
var dep_004E6CA4: TD004E9988C;
implementation
constructor TD004E9988.dep_004E9988(AOwner: TObject); begin end;
procedure TD004E9988.dep_004E9A58(const R: TVec4); begin end;
constructor TP008772B4.Create(AOwner: TObject); begin end;
constructor TV008772B4.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FA8 := dep_004E6CA4.dep_004E9988(Self);
  FA8.dep_004E9A58(dep_008F590C);
  FAC := $FFFF;
  FB4 := False;
  FB0 := 1.0;
end;
end.

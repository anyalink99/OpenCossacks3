unit GB008753B8;
interface
type
TS8 = set of 0..7;
TR4 = record P, Q: Pointer; end;
TD004E9988 = class(TObject)
  constructor dep_004E9988(AOwner: TObject);
  procedure dep_004E9A58(const P);
end;
TD004E9988C = class of TD004E9988;
TD004C05A4 = class(TObject)
  constructor dep_004C05A4;
end;
TD004C05A4C = class of TD004C05A4;
TP008753B8 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV008753B8 = class(TP008753B8)
  Pad0: array[0..$3C-4-1] of Byte;
  F3C: TS8;
  Pad1: array[0..$B0-$3D-1] of Byte;
  FB0: Single;
  FB4: TD004E9988;
  Pad2: array[0..3] of Byte;
  FBC: TD004C05A4;
  procedure dep_004CED44(A: Integer);
  constructor Create(AOwner: TObject);
end;
var dep_004E6CA4: TD004E9988C;
  dep_004BF33C: TD004C05A4C;
  dep_008FCE14: ^TR4;
implementation
constructor TD004E9988.dep_004E9988(AOwner: TObject); begin end;
procedure TD004E9988.dep_004E9A58(const P); begin end;
constructor TD004C05A4.dep_004C05A4; begin end;
constructor TP008753B8.Create(AOwner: TObject); begin end;
procedure TV008753B8.dep_004CED44(A: Integer); begin end;
constructor TV008753B8.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F3C := [0] + F3C;
  FB0 := 1;
  FB4 := dep_004E6CA4.dep_004E9988(Self);
  FB4.dep_004E9A58(dep_008FCE14^);
  FBC := dep_004BF33C.dep_004C05A4;
  dep_004CED44(0);
end;
end.

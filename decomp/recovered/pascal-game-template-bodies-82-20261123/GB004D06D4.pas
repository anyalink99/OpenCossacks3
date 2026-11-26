unit GB004D06D4;
interface
type
TR = record A, B: Int64; end;
TV = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure V30(const R: TR); virtual; abstract;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TV;
  F3C: TV;
  procedure sub_004D06D4(A, B: Int64);
end;
implementation
procedure TX.sub_004D06D4(A, B: Int64);
var R: TR;
begin
  R.A := A;
  R.B := B;
  F38.V30(R);
  F3C.V30(R);
end;
end.

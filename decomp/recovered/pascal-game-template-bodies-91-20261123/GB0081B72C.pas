unit GB0081B72C;
//META {"binds": {"GB0081B72C.TP0081B72C.Create": 5019380}, "symbol": "GB0081B72C.TV0081B72C.Create", "keep": "@TV0081B72C.Create"}
//EXTRA u/GC0081B72C.pas
{$G+}
interface
uses GC0081B72C;
type
TD00890888 = class(TObject)
  constructor dep_00890888(A: Integer; const V: TVec4; B: Integer);
end;
TD00890888C = class of TD00890888;
TD004E9988 = class(TObject)
  constructor dep_004E9988(A: Integer);
  procedure dep_004E9A58(const V: TVec4);
end;
TD004E9988C = class of TD004E9988;
TD0082AAB4 = class(TObject)
  constructor dep_0082AAB4;
end;
TD0082AAB4C = class of TD0082AAB4;
TD0085A8CC = class(TObject)
  constructor dep_0085A8CC(O: TObject);
end;
TD0085A8CCC = class of TD0085A8CC;
TP0081B72C = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV0081B72C = class(TP0081B72C)
  Pad0: array[0..$37] of Byte;
  F3C: set of 0..7;
  Pad1: array[0..$96] of Byte;
  FD4: Single;
  FD8: Single;
  FDC: Single;
  FE0: TD004E9988;
  FE4: TD00890888;
  FE8: TD00890888;
  FEC: TD00890888;
  Pad2: array[0..$83] of Byte;
  F174: TD0082AAB4;
  Pad3: array[0..7] of Byte;
  F180: Single;
  F184: Single;
  F188: Single;
  Pad4: array[0..3] of Byte;
  F190: TD0085A8CC;
  Pad5: array[0..3] of Byte;
  F198: Single;
  procedure dep_0081BF4C;
  constructor Create(AOwner: TObject);
end;
var dep_00890314: TD00890888C; dep_004E6CA4: TD004E9988C; dep_0082888C: TD0082AAB4C; dep_008582FC: TD0085A8CCC;
implementation
constructor TD00890888.dep_00890888(A: Integer; const V: TVec4; B: Integer); begin end;
constructor TD004E9988.dep_004E9988(A: Integer); begin end;
procedure TD004E9988.dep_004E9A58(const V: TVec4); begin end;
constructor TD0082AAB4.dep_0082AAB4; begin end;
constructor TD0085A8CC.dep_0085A8CC(O: TObject); begin end;
constructor TP0081B72C.Create(AOwner: TObject); begin end;
procedure TV0081B72C.dep_0081BF4C; begin end;
constructor TV0081B72C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F3C := [0, 3];
  FE4 := dep_00890314.dep_00890888(0, dep_008F4B34, 0);
  FE8 := dep_00890314.dep_00890888(0, dep_008F4B34, 0);
  FEC := dep_00890314.dep_00890888(0, dep_008F4AB4, 1);
  FE0 := dep_004E6CA4.dep_004E9988(0);
  FE0.dep_004E9A58(dep_008F591C);
  F174 := dep_0082888C.dep_0082AAB4;
  FD4 := 0;
  FD8 := 0;
  FDC := 0;
  F180 := 0.07;
  F184 := 0.07;
  F188 := 3;
  F190 := dep_008582FC.dep_0085A8CC(Self);
  F198 := 0;
  dep_0081BF4C;
end;
end.

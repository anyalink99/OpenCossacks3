unit GB005D2C68;
interface
type
TG = record A, B, C: Integer; end;
PG = ^TG;
TT = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004C0710;
  procedure dep_004C18C0(A: PG; B: Integer; C, D, E, F: Integer);
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: PG;
end;
TV = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18, F1C, F20: TT;
  Pad1: array[0..$34-$24-1] of Byte;
  F34, F38, F3C: TX;
  Pad2: array[0..$4C-$40-1] of Byte;
  F4C, F50: Integer;
  Pad3: array[0..$64-$54-1] of Byte;
  F64: PG;
  procedure sub_005D2C68(P: TP);
end;
procedure dep_004C06C0;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer);
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall;
implementation
procedure dep_004C06C0; begin end;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer); begin end;
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall; begin end;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall; begin end;
procedure TX.dep_004C0710; begin end;
procedure TX.dep_004C18C0(A: PG; B: Integer; C, D, E, F: Integer); begin end;
procedure TV.sub_005D2C68(P: TP);
begin
  if F18.F8 = 0 then begin
    dep_004C06C0;
    dep_0088F8A8(P.F64^, 0, F64, F18.F8);
    dep_004AFC4C(F64, $2801, $2601);
    dep_004AFC4C(F64, $2800, $2601);
    dep_004AFC4C(F64, $2802, $812F);
    dep_004AFC4C(F64, $2803, $812F);
    dep_004AFC34(F64, 0, $8058, F4C, F50, 0, $1908, $1406, nil);
    F34.dep_004C0710;
    F34.dep_004C18C0(F64, F18.F8, F4C, F50, F34.F10, 0);
  end;
  if F1C.F8 = 0 then begin
    dep_004C06C0;
    dep_0088F8A8(P.F64^, 0, F64, F1C.F8);
    dep_004AFC4C(F64, $2801, $2601);
    dep_004AFC4C(F64, $2800, $2601);
    dep_004AFC4C(F64, $2802, $812F);
    dep_004AFC4C(F64, $2803, $812F);
    dep_004AFC34(F64, 0, $8058, F4C, F50, 0, $1908, $1406, nil);
    F38.dep_004C0710;
    F38.dep_004C18C0(F64, F1C.F8, F4C, F50, F38.F10, 0);
  end;
  if F20.F8 = 0 then begin
    dep_004C06C0;
    dep_0088F8A8(P.F64^, 0, F64, F20.F8);
    dep_004AFC4C(F64, $2801, $2601);
    dep_004AFC4C(F64, $2800, $2601);
    dep_004AFC4C(F64, $2802, $812F);
    dep_004AFC4C(F64, $2803, $812F);
    dep_004AFC34(F64, 0, $8058, F4C, F50, 0, $1908, $1406, nil);
    F3C.dep_004C0710;
    F3C.dep_004C18C0(F64, F20.F8, F4C, F50, F3C.F10, 0);
  end;
end;
end.

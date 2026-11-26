unit GB005D2AD4;
interface
type
TG = record A, B, C: Integer; end;
PG = ^TG;
TT = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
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
  Pad0: array[0..$10-5] of Byte;
  F10: TT;
  Pad1: array[0..$30-$14-1] of Byte;
  F30: TX;
  Pad2: array[0..$44-$34-1] of Byte;
  F44, F48: Integer;
  Pad3: array[0..$64-$4C-1] of Byte;
  F64: PG;
  procedure sub_005D2AD4(P: TP);
end;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer);
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall;
implementation
procedure TT.dep_004C06C0; begin end;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer); begin end;
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall; begin end;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall; begin end;
procedure TX.dep_004C0710; begin end;
procedure TX.dep_004C18C0(A: PG; B: Integer; C, D, E, F: Integer); begin end;
procedure TV.sub_005D2AD4(P: TP);
begin
  if F10.F8 = 0 then begin
    F10.dep_004C06C0;
    dep_0088F8A8(P.F64^, 0, F64, F10.F8);
    dep_004AFC4C(F64, $2801, $2601);
    dep_004AFC4C(F64, $2800, $2601);
    dep_004AFC4C(F64, $2802, $812F);
    dep_004AFC4C(F64, $2803, $812F);
    dep_004AFC34(F64, 0, $8058, F44, F48, 0, $1908, $1406, nil);
    F30.dep_004C0710;
    F30.dep_004C18C0(F64, F10.F8, F44, F48, F30.F10, 0);
  end;
end;
end.

unit GB005D2B9C;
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
  F10: Integer; F14: TT;
  Pad1: array[0..$30-$18-1] of Byte;
  F30: TX;
  Pad2: array[0..$44-$34-1] of Byte;
  F44, F48: Integer;
  Pad4: array[0..$58-$4C-1] of Byte;
  F58: Boolean;
  Pad3: array[0..$64-$59-1] of Byte;
  F64: PG;
  function dep_005D316C: Boolean;
  procedure sub_005D2B9C(P: TP);
end;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer);
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall;
implementation
function TV.dep_005D316C: Boolean; begin end;
procedure TT.dep_004C06C0; begin end;
procedure dep_0088F8A8(const G: TG; A: Integer; B: PG; C: Integer); begin end;
procedure dep_004AFC4C(A: PG; B, C: Integer); stdcall; begin end;
procedure dep_004AFC34(A: PG; B, C, D, E, F, G, H: Integer; I: Pointer); stdcall; begin end;
procedure TX.dep_004C0710; begin end;
procedure TX.dep_004C18C0(A: PG; B: Integer; C, D, E, F: Integer); begin end;
procedure TV.sub_005D2B9C(P: TP);
begin
  if (F14.F8 = 0) and dep_005D316C then begin
    F14.dep_004C06C0;
    dep_0088F8A8(P.F64^, 0, F64, F14.F8);
    dep_004AFC4C(F64, $2801, $2601);
    dep_004AFC4C(F64, $2800, $2601);
    dep_004AFC4C(F64, $2802, $812F);
    dep_004AFC4C(F64, $2803, $812F);
    dep_004AFC4C(F64, $884B, $1909);
    dep_004AFC34(F64, 0, $81A6, F44, F48, 0, $1902, $1406, nil);
    F58 := False;
  end;
end;
end.

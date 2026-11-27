unit GB00580A44;
interface
type
TEn = (e0,e1,e2,e3,e4,e5,e6,e7,e8,e9);
TS16 = set of 0..15;
TG = class(TObject)
  Pad0: array[0..135] of Byte;
  F8C: TS16;
  Pad1: array[0..133] of Byte;
  F114: Byte;
  F115: Byte;
  Pad2: array[0..26] of Byte;
  F131: Byte;
  Pad3: Byte;
  F133: Byte;
  F134: Integer;
  procedure dep_0088EFE8(B: Byte);
  procedure dep_0088FAF8(B: Byte);
  procedure dep_0088EF90(B: Byte);
  procedure dep_0088FB78(A, B: Byte);
end;
TX = record
  Pad0: array[0..99] of Byte;
  F64: TObject;
end;
TV00580A44 = class(TObject)
  Pad0: array[0..259] of Byte;
  F108: Integer;
  F10C: array[0..3] of Integer;
  F11C, F11D, F11E: Byte;
  F11F, F120, F121, F122, F123, F124: Boolean;
  F125: Byte;
  F126: Boolean;
  procedure sub_00580A44(var X: TX);
end;
procedure dep_004AFBBC(PName: Cardinal; Params: Pointer); stdcall;
implementation
procedure TG.dep_0088EFE8(B: Byte); begin end;
procedure TG.dep_0088FAF8(B: Byte); begin end;
procedure TG.dep_0088EF90(B: Byte); begin end;
procedure TG.dep_0088FB78(A, B: Byte); begin end;
procedure dep_004AFBBC(PName: Cardinal; Params: Pointer); stdcall; begin end;
procedure TV00580A44.sub_00580A44(var X: TX);
begin
  F11F := 8 in TG(X.F64).F8C;
  F120 := 5 in TG(X.F64).F8C;
  F121 := 7 in TG(X.F64).F8C;
  F123 := 3 in TG(X.F64).F8C;
  F124 := 4 in TG(X.F64).F8C;
  F11C := TG(X.F64).F115;
  F125 := TG(X.F64).F114;
  F126 := 2 in TG(X.F64).F8C;
  F11D := TG(X.F64).F131;
  F11E := TG(X.F64).F133;
  F122 := 9 in TG(X.F64).F8C;
  F108 := TG(X.F64).F134;
  dep_004AFBBC($B00, @F10C);
  TG(X.F64).dep_0088EFE8(8);
  TG(X.F64).dep_0088EFE8(5);
  TG(X.F64).dep_0088EFE8(7);
  TG(X.F64).dep_0088EFE8(3);
  TG(X.F64).dep_0088EFE8(4);
  TG(X.F64).dep_0088FAF8(0);
  TG(X.F64).dep_0088EF90(2);
  TG(X.F64).dep_0088FB78(6, 1);
end;
end.

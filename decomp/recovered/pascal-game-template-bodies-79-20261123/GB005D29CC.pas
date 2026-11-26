unit GB005D29CC;
interface
type
TG = record A, B, C: Integer; end;
PG = ^TG;
TY = class(TObject)
  procedure dep_004C110C(A: Integer);
  procedure dep_004C10FC(A: Integer);
  procedure dep_004C10EC(A: Integer);
  procedure dep_004C111C(A: Byte);
end;
TT = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C0710;
  procedure dep_004C06C0;
  procedure dep_004C17D8(A: Integer; B: TY);
  procedure dep_004C15BC;
end;
TQ = class(TObject)
  Pad0: array[0..$120-5] of Byte;
  F120: Byte;
end;
TP = class(TObject)
  F4: TQ;
  Pad0: array[0..$64-9] of Byte;
  F64: PG;
end;
TV = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TT;
  F28, F2C: TY;
  Pad1: array[0..$44-$30-1] of Byte;
  F44, F48: Integer;
  procedure sub_005D29CC(P: TP);
end;
procedure dep_0088F2D0(const G: TG; T: TT);
procedure dep_0088F318(const G: TG; T: TT);
implementation
procedure TY.dep_004C110C(A: Integer); begin end;
procedure TY.dep_004C10FC(A: Integer); begin end;
procedure TY.dep_004C10EC(A: Integer); begin end;
procedure TY.dep_004C111C(A: Byte); begin end;
procedure TT.dep_004C0710; begin end;
procedure TT.dep_004C06C0; begin end;
procedure TT.dep_004C17D8(A: Integer; B: TY); begin end;
procedure TT.dep_004C15BC; begin end;
procedure dep_0088F2D0(const G: TG; T: TT); begin end;
procedure dep_0088F318(const G: TG; T: TT); begin end;
procedure TV.sub_005D29CC(P: TP);
begin
  F28.dep_004C110C(F48);
  F28.dep_004C10FC(F44);
  F28.dep_004C10EC($8058);
  F28.dep_004C111C(P.F4.F120);
  F2C.dep_004C110C(F48);
  F2C.dep_004C10FC(F44);
  F2C.dep_004C10EC($81A6);
  F2C.dep_004C111C(P.F4.F120);
  F24.dep_004C0710;
  if F24.F8 = 0 then F24.dep_004C06C0;
  dep_0088F2D0(P.F64^, F24);
  F24.dep_004C17D8($8CE0, F28);
  F24.dep_004C17D8($8D00, F2C);
  dep_0088F318(P.F64^, F24);
  F24.dep_004C15BC;
end;
end.

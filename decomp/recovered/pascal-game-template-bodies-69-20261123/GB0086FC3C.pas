unit GB0086FC3C;
interface
type
TW0086FC3C_0 = class;
TW0086FC3C_1 = class;
TW0086FC3C_2 = class;
TW0086FC3C_3 = class;
TV0086FC3C = class;
TW0086FC3C_0 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW0086FC3C_1;
end;
TW0086FC3C_1 = class(TObject)
  function dep_005515FC(P0: Integer): Integer;
end;
TW0086FC3C_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0086FC3C_0;
end;
TW0086FC3C_3 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW0086FC3C_2;
end;
TV0086FC3C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0086FC3C_3;
  procedure dep_0086FC7C(P0: Integer; P1: Byte; P2: Byte);
  procedure sub_0086FC3C(A: Integer; B: Byte; S0: Byte);
end;
implementation
function TW0086FC3C_1.dep_005515FC(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0086FC3C.dep_0086FC7C(P0: Integer; P1: Byte; P2: Byte);
begin end;
procedure TV0086FC3C.sub_0086FC3C(A: Integer; B: Byte; S0: Byte);
begin
  dep_0086FC7C(F8.FA4.FA0.F120.dep_005515FC(A), B, S0);
end;
end.

unit GB0086FCB0;
interface
type
TW0086FCB0_0 = class;
TW0086FCB0_1 = class;
TW0086FCB0_2 = class;
TW0086FCB0_3 = class;
TV0086FCB0 = class;
TW0086FCB0_0 = class(TObject)
  Pad0: array[0..283] of Byte;
  F120: TW0086FCB0_1;
end;
TW0086FCB0_1 = class(TObject)
  function dep_005515FC(P0: Integer): Integer;
end;
TW0086FCB0_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW0086FCB0_0;
end;
TW0086FCB0_3 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: TW0086FCB0_2;
end;
TV0086FCB0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0086FCB0_3;
  procedure dep_0086FCF0(P0: Integer; P1: Byte; P2: Byte);
  procedure sub_0086FCB0(A: Integer; B: Byte; S0: Byte);
end;
implementation
function TW0086FCB0_1.dep_005515FC(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0086FCB0.dep_0086FCF0(P0: Integer; P1: Byte; P2: Byte);
begin end;
procedure TV0086FCB0.sub_0086FCB0(A: Integer; B: Byte; S0: Byte);
begin
  dep_0086FCF0(F8.FA4.FA0.F120.dep_005515FC(A), B, S0);
end;
end.

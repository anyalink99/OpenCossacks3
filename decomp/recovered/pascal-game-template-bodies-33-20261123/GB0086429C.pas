unit GB0086429C;
interface
type
TV0086429C = class;
TW0086429C_1 = class;
TV0086429C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0086429C_1;
  procedure sub_0086429C(A: Integer; B: Integer; S0: Single);
end;
TW0086429C_1 = class(TObject)
  procedure dep_00865418(P0: Integer; const P1: AnsiString);
end;
procedure dep_0089A60C(var P0; P1: Extended);
implementation
procedure TW0086429C_1.dep_00865418(P0: Integer; const P1: AnsiString);
begin end;
procedure dep_0089A60C(var P0; P1: Extended);
begin end;
procedure TV0086429C.sub_0086429C(A: Integer; B: Integer; S0: Single);
var L4: AnsiString;
begin
  dep_0089A60C(L4, S0);
  F18.dep_00865418(A, L4);
end;
end.

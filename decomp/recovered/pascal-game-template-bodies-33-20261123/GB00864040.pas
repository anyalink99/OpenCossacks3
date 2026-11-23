unit GB00864040;
interface
type
TV00864040 = class;
TW00864040_1 = class;
TV00864040 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00864040_1;
  procedure sub_00864040(A: Integer; B: Integer; S0: Single);
end;
TW00864040_1 = class(TObject)
  procedure dep_00865458(P0: Integer; const P1: AnsiString);
end;
procedure dep_0089A60C(var P0; P1: Extended);
implementation
procedure TW00864040_1.dep_00865458(P0: Integer; const P1: AnsiString);
begin end;
procedure dep_0089A60C(var P0; P1: Extended);
begin end;
procedure TV00864040.sub_00864040(A: Integer; B: Integer; S0: Single);
var L4: AnsiString;
begin
  dep_0089A60C(L4, S0);
  F18.dep_00865458(A, L4);
end;
end.

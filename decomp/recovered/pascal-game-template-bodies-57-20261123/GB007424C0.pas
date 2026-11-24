unit GB007424C0;
interface
type
TV007424C0 = class;
TW007424C0_1 = class;
TW007424C0_2 = class;
TV007424C0 = class(TObject)
  F4: TW007424C0_2;
  Pad0: array[0..268] of Byte;
  F115: Byte;
  procedure sub_007424C0(A: Byte);
end;
TW007424C0_1 = class(TObject)
  Pad0: array[0..615] of Byte;
  F26C: Byte;
  Pad1: array[0..175] of Byte;
  F31D: Byte;
end;
TW007424C0_2 = class(TObject)
  function dep_00710280: TW007424C0_1;
end;
procedure dep_007AC124(P0: TObject; P1: Boolean);
implementation
function TW007424C0_2.dep_00710280: TW007424C0_1;
begin Result := nil; end;
procedure dep_007AC124(P0: TObject; P1: Boolean);
begin end;
procedure TV007424C0.sub_007424C0(A: Byte);
var T0: TW007424C0_1;
begin
  F115 := A;
  dep_007AC124(F4.dep_00710280, (A = 1));
  T0 := F4.dep_00710280;
  T0.F31D := (T0.F26C xor 1);
end;
end.

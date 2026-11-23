unit GB007A2734;
interface
type
TV007A2734 = class;
TW007A2734_1 = class;
TV007A2734 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..7] of Byte;
  F14: Integer;
  procedure sub_007A2734(A: TW007A2734_1);
end;
TW007A2734_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4(var P0; P1: Integer); virtual;
  procedure dep_00846A88(P0: Integer);
end;
implementation
procedure TW007A2734_1.V0;
begin end;
procedure TW007A2734_1.V1;
begin end;
procedure TW007A2734_1.V2;
begin end;
procedure TW007A2734_1.V3;
begin end;
procedure TW007A2734_1.V4(var P0; P1: Integer);
begin end;
procedure TW007A2734_1.dep_00846A88(P0: Integer);
begin end;
procedure TV007A2734.sub_007A2734(A: TW007A2734_1);
begin
  if Pointer(A) = nil then Exit;
  A.V4(F8, 8);
  A.dep_00846A88(F14);
  A.V4(F4, 1);
end;
end.

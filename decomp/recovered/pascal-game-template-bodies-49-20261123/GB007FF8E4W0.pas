unit GB007FF8E4W0;
interface
type
TW007FF8E4_0 = class;
TV007FF8E4 = class;
TW007FF8E4_0 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: Integer;
  FD0: Integer;
end;
TV007FF8E4 = class(TObject)
  procedure dep_007FF838(P0: TObject);
  procedure dep_007FF930(P0: Integer);
  procedure dep_007FF960(P0: Integer);
  procedure dep_004CAB18(P0: TObject);
  procedure sub_007FF8E4(A: TW007FF8E4_0);
end;
TC007FE570 = class(TW007FF8E4_0) end;
implementation
procedure TV007FF8E4.dep_007FF838(P0: TObject);
begin end;
procedure TV007FF8E4.dep_007FF930(P0: Integer);
begin end;
procedure TV007FF8E4.dep_007FF960(P0: Integer);
begin end;
procedure TV007FF8E4.dep_004CAB18(P0: TObject);
begin end;
procedure TV007FF8E4.sub_007FF8E4(A: TW007FF8E4_0);
begin
  if (A is TC007FE570) then begin
dep_007FF838(A);
with TW007FF8E4_0(A) do begin
dep_007FF930(FCC);
dep_007FF960(FD0);
end;
end;
  dep_004CAB18(A);
end;
end.

unit GB007F8624I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW007F8624_0 = class;
TV007F8624 = class;
TW007F8624_2 = class;
TW007F8624_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV007F8624 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW007F8624_0;
  procedure sub_007F8624(A: Integer);
end;
TW007F8624_2 = class(TObject)

end;
function dep_004AFD74(P0: Integer): Integer; stdcall;
procedure dep_004AFDCC(P0: Integer);
procedure dep_007F0244(P0: TObject; P1: Integer);
procedure dep_004AFDBC;
implementation
function dep_004AFD74(P0: Integer): Integer; stdcall;
begin Result := 0; end;
procedure dep_004AFDCC(P0: Integer);
begin end;
procedure dep_007F0244(P0: TObject; P1: Integer);
begin end;
procedure dep_004AFDBC;
begin end;
procedure TV007F8624.sub_007F8624(A: Integer);
var I1: Integer;
begin
  dep_004AFDCC(dep_004AFD74(5888));
  for I1 := ((FA0.FC) - 1) downto 0 do begin
dep_007F0244(TW007F8624_2(PA4(FA0.F8)^[I1]), A);
end;
  dep_004AFDBC;
end;
end.

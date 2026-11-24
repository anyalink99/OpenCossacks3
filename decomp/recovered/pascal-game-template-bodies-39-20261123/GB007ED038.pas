unit GB007ED038;
interface
type
TV007ED038 = class;
TW007ED038_1 = class;
TV007ED038 = class(TObject)
  procedure dep_004C4490(P0: TObject);
  procedure dep_007ED094(P0: Integer);
  procedure dep_007ED0A4(P0: Integer);
  procedure dep_007ED0B4(P0: Integer);
  procedure dep_007ED0C4(P0: Integer);
  procedure sub_007ED038(A: TW007ED038_1);
end;
TW007ED038_1 = class(TObject)
  function dep_0042A020: Integer;
end;
implementation
procedure TV007ED038.dep_004C4490(P0: TObject);
begin end;
procedure TV007ED038.dep_007ED094(P0: Integer);
begin end;
procedure TV007ED038.dep_007ED0A4(P0: Integer);
begin end;
procedure TV007ED038.dep_007ED0B4(P0: Integer);
begin end;
procedure TV007ED038.dep_007ED0C4(P0: Integer);
begin end;
function TW007ED038_1.dep_0042A020: Integer;
begin Result := 0; end;
procedure TV007ED038.sub_007ED038(A: TW007ED038_1);
begin
  dep_004C4490(A);
  A.dep_0042A020;
  dep_007ED094(A.dep_0042A020);
  dep_007ED0A4(A.dep_0042A020);
  dep_007ED0B4(A.dep_0042A020);
  dep_007ED0C4(A.dep_0042A020);
end;
end.

unit GB007071F0;
interface
type
TW007071F0_0 = class;
TV007071F0 = class;
TW007071F0_2 = class;
TW007071F0_0 = class(TObject)
  function dep_0051F588: Integer;
end;
TV007071F0 = class(TObject)
  procedure dep_0051FCB0(P0: TObject);
  procedure sub_007071F0(A: TW007071F0_0; B: TW007071F0_2);
end;
TW007071F0_2 = class(TObject)
  procedure dep_0051FCB0(P0: TObject);
end;
implementation
function TW007071F0_0.dep_0051F588: Integer;
begin Result := 0; end;
procedure TV007071F0.dep_0051FCB0(P0: TObject);
begin end;
procedure TW007071F0_2.dep_0051FCB0(P0: TObject);
begin end;
procedure TV007071F0.sub_007071F0(A: TW007071F0_0; B: TW007071F0_2);
begin
  if A.dep_0051F588 <> 0 then Exit;
  if Pointer(B) = nil then begin
dep_0051FCB0(A);
end else begin
B.dep_0051FCB0(A);
end;
end;
end.

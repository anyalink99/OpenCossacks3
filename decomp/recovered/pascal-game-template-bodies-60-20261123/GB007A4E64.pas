unit GB007A4E64;
interface
type TD007A48D0 = class(TObject) constructor dep_007A48D0(P0: TObject); end; TD007A48D0C = class of TD007A48D0;
type
TV007A4E64 = class;
TW007A4E64_1 = class;
TW007A4E64_2 = class;
TV007A4E64 = class(TObject)
  F4: TW007A4E64_1;
  function sub_007A4E64: Integer;
end;
TW007A4E64_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW007A4E64_2 = class(TObject)

end;
var dep_007A261C: TD007A48D0C;
implementation
constructor TD007A48D0.dep_007A48D0(P0: TObject);
begin end;
procedure TW007A4E64_1.dep_0089DD90(P0: TObject);
begin end;
function TV007A4E64.sub_007A4E64: Integer;
var L0: TD007A48D0;
begin
  L0 := dep_007A261C.dep_007A48D0(Self);
  F4.dep_0089DD90(L0);
  Result := Integer(L0);
end;
end.

unit GB007D31D0;
interface
type
TV007D31D0 = class;
TW007D31D0_1 = class;
TV007D31D0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW007D31D0_1;
  Pad1: array[0..79] of Byte;
  F5C: Integer;
  procedure dep_007D1AA0(P0: Integer);
  function dep_007D20A8: Integer;
  procedure sub_007D31D0;
end;
TW007D31D0_1 = class(TObject)
  procedure dep_007CA4F8(P0: Integer);
end;
implementation
procedure TV007D31D0.dep_007D1AA0(P0: Integer);
begin end;
function TV007D31D0.dep_007D20A8: Integer;
begin Result := 0; end;
procedure TW007D31D0_1.dep_007CA4F8(P0: Integer);
begin end;
procedure TV007D31D0.sub_007D31D0;
begin
  dep_007D1AA0(0);
  if F5C = 0 then Exit;
  F8.dep_007CA4F8(dep_007D20A8);
end;
end.

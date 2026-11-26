unit GB00892598;
//M sub_00892598
interface
function dep_0040D1C0(const S: AnsiString): AnsiString;
procedure sub_00892598(const A: AnsiString; var B: AnsiString);
implementation
function dep_0040D1C0(const S: AnsiString): AnsiString; begin end;
procedure sub_00892598(const A: AnsiString; var B: AnsiString);
begin
  B := A;
  if Length(B) <> 0 then begin
    while B[Length(B)] in ['/', '\'] do
      Delete(B, Length(B), Length(B));
    B := dep_0040D1C0(B);
  end;
end;
end.

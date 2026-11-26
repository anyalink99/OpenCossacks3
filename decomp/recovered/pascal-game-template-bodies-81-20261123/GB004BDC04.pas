unit GB004BDC04;
interface
var
  dep_00902DFC: Integer;
  dep_00902E00: Integer;
procedure dep_004BDB78;
function dep_0040836C(P: PChar): Integer; stdcall;
function dep_004081EC(H: Integer): LongBool; stdcall;
function sub_004BDC04(const A, B: AnsiString): Boolean;
implementation
procedure dep_004BDB78; begin end;
function dep_0040836C(P: PChar): Integer; stdcall; begin Result := 0; end;
function dep_004081EC(H: Integer): LongBool; stdcall; begin Result := False; end;
function sub_004BDC04(const A, B: AnsiString): Boolean;
begin
  Result := False;
  dep_004BDB78;
  dep_00902DFC := dep_0040836C(PChar(A));
  dep_00902E00 := dep_0040836C(PChar(B));
  if (dep_00902DFC <> 0) and (dep_00902E00 <> 0) then
    Result := True
  else begin
    if dep_00902DFC <> 0 then dep_004081EC(dep_00902DFC);
    if dep_00902E00 <> 0 then dep_004081EC(dep_00902E00);
  end;
end;
end.

unit GB0060DDB4;
interface
type
TV0060DDB4 = class(TObject) procedure sub_0060DDB4(A: Integer; B: Integer; S0: Byte); end;
function dep_008CE248: Integer;
procedure dep_00479174(P0: Integer);
procedure dep_0047916C(P0: Integer);
implementation
function dep_008CE248: Integer;
begin Result := 0; end;
procedure dep_00479174(P0: Integer);
begin end;
procedure dep_0047916C(P0: Integer);
begin end;
procedure TV0060DDB4.sub_0060DDB4(A: Integer; B: Integer; S0: Byte);
begin
  if dep_008CE248 = 0 then Exit;
  if S0 <> 0 then begin
dep_00479174(dep_008CE248);
end else begin
dep_0047916C(dep_008CE248);
end;
end;
end.

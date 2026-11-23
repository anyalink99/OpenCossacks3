unit GB0080050C;
interface
type
TW0080050C_0 = class;
TW0080050C_1 = class;
TV0080050C = class;
TW0080050C_3 = class;
TW0080050C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW0080050C_1 = class(TObject)

end;
TV0080050C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW0080050C_3;
  procedure sub_0080050C(A: TW0080050C_0; B: TW0080050C_1);
end;
TW0080050C_3 = class(TObject)
  procedure dep_007FF930(P0: TObject);
  procedure dep_007FFB50(P0: TObject);
end;
TC004C6550 = class(TW0080050C_1) end;
implementation
function TW0080050C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0080050C_3.dep_007FF930(P0: TObject);
begin end;
procedure TW0080050C_3.dep_007FFB50(P0: TObject);
begin end;
procedure TV0080050C.sub_0080050C(A: TW0080050C_0; B: TW0080050C_1);
begin
  if (A.dep_0040BE30('Sun')) and ((B is TC004C6550)) then begin
F14.dep_007FF930(B);
end else begin
if not A.dep_0040BE30('Slices') then Exit;
F14.dep_007FFB50(B);
end;
end;
end.

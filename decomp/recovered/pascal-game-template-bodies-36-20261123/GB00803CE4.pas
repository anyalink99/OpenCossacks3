unit GB00803CE4;
interface
type
TW00803CE4_0 = class;
TV00803CE4 = class;
TW00803CE4_2 = class;
TW00803CE4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00803CE4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00803CE4_2;
  procedure sub_00803CE4(A: TW00803CE4_0; B: Integer; S0: Single);
end;
TW00803CE4_2 = class(TObject)
  procedure dep_008030FC(P0: Single);
  procedure dep_008030EC(P0: Single);
  procedure dep_008030D4(P0: Single);
  procedure dep_0080310C(P0: Single);
  procedure dep_00803138(P0: Single);
end;
implementation
function TW00803CE4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00803CE4_2.dep_008030FC(P0: Single);
begin end;
procedure TW00803CE4_2.dep_008030EC(P0: Single);
begin end;
procedure TW00803CE4_2.dep_008030D4(P0: Single);
begin end;
procedure TW00803CE4_2.dep_0080310C(P0: Single);
begin end;
procedure TW00803CE4_2.dep_00803138(P0: Single);
begin end;
procedure TV00803CE4.sub_00803CE4(A: TW00803CE4_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('TimeLimit') then begin
F14.dep_008030FC(S0);
end else begin
if A.dep_0040BE30('MinDistance') then begin
F14.dep_008030EC(S0);
end else begin
if A.dep_0040BE30('Alpha') then begin
F14.dep_008030D4(S0);
end else begin
if A.dep_0040BE30('UVScale') then begin
F14.dep_0080310C(S0);
end else begin
if not A.dep_0040BE30('MarkWidth') then Exit;
F14.dep_00803138(S0);
end;
end;
end;
end;
end;
end.

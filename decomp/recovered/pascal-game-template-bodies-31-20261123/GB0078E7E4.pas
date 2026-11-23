unit GB0078E7E4;
interface
type
TV0078E7E4 = class;
TW0078E7E4_1 = class;
TV0078E7E4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0078E7E4_1;
  F1C: Boolean;
  function dep_0078E2F8: Boolean;
  function dep_0078E2EC: Boolean;
  procedure dep_0078E954(P0: Integer);
  procedure sub_0078E7E4(A: Integer);
end;
TW0078E7E4_1 = class(TObject)
  procedure dep_0078DFD4(P0: Integer);
end;
implementation
function TV0078E7E4.dep_0078E2F8: Boolean;
begin Result := False; end;
function TV0078E7E4.dep_0078E2EC: Boolean;
begin Result := False; end;
procedure TV0078E7E4.dep_0078E954(P0: Integer);
begin end;
procedure TW0078E7E4_1.dep_0078DFD4(P0: Integer);
begin end;
procedure TV0078E7E4.sub_0078E7E4(A: Integer);
begin
  if (dep_0078E2F8) and (F1C) then begin
if dep_0078E2EC then begin
dep_0078E954(A);
F18.dep_0078DFD4(A);
Exit;
end;
end;
  if not dep_0078E2F8 then Exit;
  if not dep_0078E2EC then Exit;
  dep_0078E954(A);
end;
end.

unit GB0075DFE4;
interface
type
TV0075DFE4 = class;
TW0075DFE4_1 = class;
TW0075DFE4_2 = class;
TV0075DFE4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0075DFE4_1;
  function dep_0075E0B8(P0: TObject): Boolean;
  procedure sub_0075DFE4(A: TW0075DFE4_2);
end;
TW0075DFE4_1 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW0075DFE4_2 = class(TObject)
  Pad0: array[0..279] of Byte;
  F11C: Byte;
  Pad1: array[0..50] of Byte;
  F150: Byte;
  procedure dep_007BE014(P0: Byte);
end;
TC007C3160 = class(TW0075DFE4_2) end;
TC0080973C = class(TW0075DFE4_2) end;
TC007AF5E8 = class(TW0075DFE4_2) end;
implementation
function TV0075DFE4.dep_0075E0B8(P0: TObject): Boolean;
begin Result := False; end;
procedure TW0075DFE4_1.dep_0089DD90(P0: TObject);
begin end;
procedure TW0075DFE4_2.dep_007BE014(P0: Byte);
begin end;
procedure TV0075DFE4.sub_0075DFE4(A: TW0075DFE4_2);
begin
  if dep_0075E0B8(A) then Exit;
  F8.dep_0089DD90(A);
  if (A is TC007C3160) then begin
A.F150 := 1;
end else begin
if (A is TC0080973C) then begin
A.F11C := 1;
end else begin
if not (A is TC007AF5E8) then Exit;
A.dep_007BE014(1);
end;
end;
end;
end.

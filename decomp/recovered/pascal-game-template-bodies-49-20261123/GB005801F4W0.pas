unit GB005801F4W0;
interface
type
TW005801F4_0 = class;
TV005801F4 = class;
TW005801F4_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
end;
TV005801F4 = class(TObject)
  procedure dep_0058031C(P0: Integer);
  procedure dep_00580328(P0: Integer);
  procedure sub_005801F4(A: TW005801F4_0);
end;
TC0057F134 = class(TW005801F4_0) end;
implementation
procedure TV005801F4.dep_0058031C(P0: Integer);
begin end;
procedure TV005801F4.dep_00580328(P0: Integer);
begin end;
procedure TV005801F4.sub_005801F4(A: TW005801F4_0);
begin
  if not (A is TC0057F134) then Exit;
with TW005801F4_0(A) do begin
  dep_0058031C(F18);
  dep_00580328(F1C);
end;
end;
end.

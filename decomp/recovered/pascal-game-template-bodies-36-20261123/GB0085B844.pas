unit GB0085B844;
interface
type
TW0085B844_0 = class;
TV0085B844 = class;
TW0085B844_2 = class;
TW0085B844_0 = class(TObject)
  F4: TW0085B844_2;
  Pad0: array[0..8] of Byte;
  F11: Byte;
  Pad1: array[0..30] of Byte;
  F31: Boolean;
  Pad2: array[0..33] of Byte;
  F54: Integer;
end;
TV0085B844 = class(TObject)
  function dep_0085ABF8: TW0085B844_0;
  procedure sub_0085B844(A: Integer);
end;
TW0085B844_2 = class(TObject)
  function dep_004C0F3C(P0: Integer): Integer;
  procedure dep_004C1094(P0: Integer; P1: Integer);
end;
var dep_008FAC48: Integer;
implementation
function TV0085B844.dep_0085ABF8: TW0085B844_0;
begin Result := nil; end;
function TW0085B844_2.dep_004C0F3C(P0: Integer): Integer;
begin Result := 0; end;
procedure TW0085B844_2.dep_004C1094(P0: Integer; P1: Integer);
begin end;
procedure TV0085B844.sub_0085B844(A: Integer);
var L0: TW0085B844_0;
begin
  L0 := dep_0085ABF8;
  if L0 = nil then Exit;
  if not L0.F31 then Exit;
  if (L0.F11 and 1) = 0 then Exit;
  if L0.F54 = -1 then begin
L0.F54 := L0.F4.dep_004C0F3C(dep_008FAC48);
end;
  if L0.F54 < 0 then Exit;
  L0.F4.dep_004C1094(L0.F54, A);
end;
end.

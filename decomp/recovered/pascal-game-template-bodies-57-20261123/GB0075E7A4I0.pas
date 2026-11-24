unit GB0075E7A4I0;
interface
type
TV0075E7A4 = class;
TW0075E7A4_1 = class;
TW0075E7A4_2 = class;
TV0075E7A4 = class(TObject)
  function dep_0075E50C: Integer;
  procedure sub_0075E7A4(A: TW0075E7A4_1; B: Integer; S0: Single; S1: Single);
end;
TW0075E7A4_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW0075E7A4_2;
  procedure dep_0089DE54(P0: Integer);
end;
TW0075E7A4_2 = class(TObject)

end;
TC007C3160 = class(TW0075E7A4_2) end;
procedure dep_008233F4(P0: Integer; P1: TObject; P2: Single; P3: Single);
implementation
function TV0075E7A4.dep_0075E50C: Integer;
begin Result := 0; end;
function TW0075E7A4_1.dep_0089DF30(P0: Integer): TW0075E7A4_2;
begin Result := nil; end;
procedure TW0075E7A4_1.dep_0089DE54(P0: Integer);
begin end;
procedure dep_008233F4(P0: Integer; P1: TObject; P2: Single; P3: Single);
begin end;
procedure TV0075E7A4.sub_0075E7A4(A: TW0075E7A4_1; B: Integer; S0: Single; S1: Single);
var I1: Integer; L2: TW0075E7A4_2;
begin
  if dep_0075E50C = 0 then Exit;
  if A = nil then Exit;
  dep_008233F4(dep_0075E50C, A, S0, S1);
  for I1 := ((A.FC) - 1) downto 0 do begin
L2 := A.dep_0089DF30(I1);
if not (L2 is TC007C3160) then begin
A.dep_0089DE54(I1);
end;
end;
end;
end.

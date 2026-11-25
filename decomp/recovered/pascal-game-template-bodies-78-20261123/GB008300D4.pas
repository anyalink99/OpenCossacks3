unit GB008300D4;
interface
type
{$A1}
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0082EB00(X, Y: Integer): Boolean;
  procedure dep_0082EE04(X, Y: Integer; H: Single);
  procedure dep_0082FD6C(X, Y: Integer; Flag: Boolean; R: Byte);
  procedure dep_008308E8(X, Y: Integer);
  procedure sub_008300D4(CX, CY: Integer; Flag: Boolean; R: Byte; Spd: Single);
end;
{$A8}
procedure dep_004033B8;
function dep_00403A28: Extended;
function dep_004A698C(A: Single): Integer;
implementation
function TX.dep_0082EB00(X, Y: Integer): Boolean; begin Result := False; end;
procedure TX.dep_0082EE04(X, Y: Integer; H: Single); begin end;
procedure TX.dep_0082FD6C(X, Y: Integer; Flag: Boolean; R: Byte); begin end;
procedure TX.dep_008308E8(X, Y: Integer); begin end;
procedure dep_004033B8; begin end;
function dep_00403A28: Extended; begin Result := 0; end;
function dep_004A698C(A: Single): Integer; begin Result := 0; end;
procedure TX.sub_008300D4(CX, CY: Integer; Flag: Boolean; R: Byte; Spd: Single);
var
  X, PX, PY: Integer;
  Y, K: Integer;
begin
  dep_004033B8;
  for X := CX - R to CX + R do
    for Y := CY - R to CY + R do
      if dep_0082EB00(X, Y) then
      begin
        PX := F4 div 2 + X;
        PY := F8 div 2 + Y;
        if not Flag then
          dep_0082EE04(PX, PY, (dep_00403A28 - 0.5) * Spd)
        else if Sqr(R) + 0.001 >= Sqr(CX - X) + Sqr(CY - Y) then
          dep_0082EE04(PX, PY, (dep_00403A28 - 0.5) * Spd);
      end;
  for K := 0 to dep_004A698C(Spd * 0.25) do
  begin
    dep_0082FD6C(CX, CY, Flag, R);
    dep_0082FD6C(CX, CY, Flag, R);
  end;
  Inc(R);
  for X := CX - R to CX + R do
    for Y := CY - R to CY + R do
      dep_008308E8(F4 div 2 + X, -Y + F8 div 2);
end;
end.

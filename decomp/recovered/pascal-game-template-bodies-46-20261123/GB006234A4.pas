unit GB006234A4;
interface
type
TW006234A4_0 = class;
TV006234A4 = class;
TW006234A4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV006234A4 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: AnsiString;
  F6C: AnsiString;
  procedure dep_0062404C;
  procedure dep_0062415C;
  procedure dep_0062091C(P0: TObject; const P1: AnsiString);
  procedure sub_006234A4(A: TW006234A4_0; B: AnsiString);
end;
implementation
function TW006234A4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV006234A4.dep_0062404C;
begin end;
procedure TV006234A4.dep_0062415C;
begin end;
procedure TV006234A4.dep_0062091C(P0: TObject; const P1: AnsiString);
begin end;
procedure TV006234A4.sub_006234A4(A: TW006234A4_0; B: AnsiString);
begin
  if A.dep_0040BE30('OnTerrainCollideEvent') then begin
F68 := B;
end else begin
if A.dep_0040BE30('OnStopEvent') then begin
F6C := B;
end else begin
if A.dep_0040BE30('GetDirectionBySpeedAndTrgPos') then begin
dep_0062404C;
end else begin
if A.dep_0040BE30('SetupSpeedByDirection') then begin
dep_0062415C;
end else begin
dep_0062091C(A, B);
end;
end;
end;
end;
end;
end.

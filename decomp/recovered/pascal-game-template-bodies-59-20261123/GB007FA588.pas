unit GB007FA588;
interface
type
TW007FA588_0 = class;
TV007FA588 = class;
TW007FA588_2 = class;
TW007FA588_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV007FA588 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007FA588_2;
  Pad1: array[0..31] of Byte;
  F38: Single;
  procedure sub_007FA588(A: TW007FA588_0; B: Integer; S0: Single);
end;
TW007FA588_2 = class(TObject)
  Pad0: array[0..175] of Byte;
  FB4: Single;
  Pad1: array[0..11] of Byte;
  FC4: Single;
  FC8: Single;
  Pad2: array[0..3] of Byte;
  FD0: Single;
  FD4: Single;
  Pad3: array[0..3] of Byte;
  FDC: Single;
  FE0: Single;
  FE4: Single;
  Pad4: array[0..3] of Byte;
  FEC: Single;
  FF0: Single;
  FF4: Single;
  FF8: Single;
  Pad5: array[0..15] of Byte;
  F10C: Single;
  Pad6: array[0..63] of Byte;
  F150: Single;
  F154: Single;
  F158: Single;
  F15C: Single;
  F160: Single;
  F164: Single;
  F168: Single;
  F16C: Single;
  F170: Single;
  procedure dep_00876CB0(P0: Single);
  procedure dep_00876B7C(P0: Single);
  procedure dep_00876B9C(P0: Single);
  procedure dep_00876BBC(P0: Single);
  procedure dep_00876BDC(P0: Single);
end;
implementation
function TW007FA588_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007FA588_2.dep_00876CB0(P0: Single);
begin end;
procedure TW007FA588_2.dep_00876B7C(P0: Single);
begin end;
procedure TW007FA588_2.dep_00876B9C(P0: Single);
begin end;
procedure TW007FA588_2.dep_00876BBC(P0: Single);
begin end;
procedure TW007FA588_2.dep_00876BDC(P0: Single);
begin end;
procedure TV007FA588.sub_007FA588(A: TW007FA588_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('SquareSize') then begin
F14.dep_00876CB0(S0);
end else begin
if A.dep_0040BE30('Width') then begin
F14.dep_00876B7C(S0);
end else begin
if A.dep_0040BE30('Height') then begin
F14.dep_00876B9C(S0);
end else begin
if A.dep_0040BE30('Rotation') then begin
F14.dep_00876BBC(S0);
end else begin
if A.dep_0040BE30('AlphaChannel') then begin
F14.dep_00876BDC(S0);
end else begin
if A.dep_0040BE30('StartTime') then begin
F14.FD0 := S0;
end else begin
if A.dep_0040BE30('StartPower') then begin
F14.FD4 := S0;
end else begin
if A.dep_0040BE30('LifeTime') then begin
F14.FDC := S0;
end else begin
if A.dep_0040BE30('EndTime') then begin
F14.FEC := S0;
end else begin
if A.dep_0040BE30('EndPower') then begin
F14.FF0 := S0;
end else begin
if A.dep_0040BE30('BirthTime') then begin
F14.FF4 := S0;
end else begin
if A.dep_0040BE30('CurrTime') then begin
F14.FF8 := S0;
end else begin
if A.dep_0040BE30('Turn') then begin
F14.FB4 := S0;
end else begin
if A.dep_0040BE30('StartScale') then begin
F14.FC4 := S0;
end else begin
if A.dep_0040BE30('StartRotation') then begin
F14.FC8 := S0;
end else begin
if A.dep_0040BE30('EndScale') then begin
F14.FE0 := S0;
end else begin
if A.dep_0040BE30('EndRotation') then begin
F14.FE4 := S0;
end else begin
if A.dep_0040BE30('SleepTime') then begin
F14.F10C := S0;
end else begin
if A.dep_0040BE30('TurnTime') then begin
F14.F150 := S0;
end else begin
if A.dep_0040BE30('TurnDelta') then begin
F14.F154 := S0;
end else begin
if A.dep_0040BE30('ScrollTime') then begin
F14.F158 := S0;
end else begin
if A.dep_0040BE30('ScrollDelta') then begin
F14.F15C := S0;
end else begin
if A.dep_0040BE30('AlphaStartFactor') then begin
F14.F160 := S0;
end else begin
if A.dep_0040BE30('AlphaEndFactor') then begin
F14.F164 := S0;
end else begin
if A.dep_0040BE30('AlphaTime') then begin
F14.F168 := S0;
end else begin
if A.dep_0040BE30('AlphaDelta') then begin
F14.F16C := S0;
end else begin
if A.dep_0040BE30('AlphaPower') then begin
F14.F170 := S0;
end else begin
if A.dep_0040BE30('CurrTimeScale') then begin
F14.FC4 := S0;
F14.FE0 := S0;
end else begin
if A.dep_0040BE30('CurrTimeRotation') then begin
F14.FC8 := S0;
F14.FE4 := S0;
end else begin
if not A.dep_0040BE30('AnimFadeTime') then Exit;
F38 := S0;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end;
end.

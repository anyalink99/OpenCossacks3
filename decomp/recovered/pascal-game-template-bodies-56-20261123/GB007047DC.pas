unit GB007047DC;
interface
type
TV007047DC = class;
TV007047DC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  Pad1: array[0..607] of Byte;
  F298: Byte;
  Pad2: array[0..6] of Byte;
  F2A0: Integer;
  F2A4: Integer;
  function dep_007047AC: Boolean;
  procedure dep_00704638(P0: Integer; P1: Pointer);
  procedure dep_00704534;
  procedure dep_00704E80;
  procedure sub_007047DC(A: Boolean; B: Integer; S0: Integer; S1: Integer);
end;
function dep_00703BE8: Boolean;
procedure dep_00703830;
procedure dep_00703AA0;
procedure dep_00703A08;
implementation
function TV007047DC.dep_007047AC: Boolean;
begin Result := False; end;
procedure TV007047DC.dep_00704638(P0: Integer; P1: Pointer);
begin end;
procedure TV007047DC.dep_00704534;
begin end;
procedure TV007047DC.dep_00704E80;
begin end;
function dep_00703BE8: Boolean;
begin Result := False; end;
procedure dep_00703830;
begin end;
procedure dep_00703AA0;
begin end;
procedure dep_00703A08;
begin end;
procedure TV007047DC.sub_007047DC(A: Boolean; B: Integer; S0: Integer; S1: Integer);
begin
  if (not dep_007047AC) and (dep_00703BE8) and (F34 <> 0) then begin
dep_00704638(100, @dep_00703830);
dep_00704638(102, @dep_00703AA0);
dep_00704638(101, @dep_00703A08);
F2A0 := S1;
F2A4 := S0;
dep_00704534;
F298 := 1;
if A then begin
dep_00704E80;
end;
end;
  dep_007047AC;
end;
end.

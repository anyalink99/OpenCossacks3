unit GB007D316C;
interface
type
TA = class(TObject) public
  FPad: array[0..$A7] of Byte; FAC: Integer;
end;
TF = class(TObject)
  function dep_00872230: Boolean;
end;
TS = class(TObject) public
  F4: Integer; F8: TA; FPad: array[0..$DF] of Byte; FEC: TF; FPad2: array[0..$3B] of Byte; F12C: Integer;
  procedure dep_007D5DDC(A, B: Single);
  procedure dep_007D31F8(A, B: Single);
  procedure dep_007D383C(A, B: Single);
  procedure sub_007D316C(A, B: Single);
end;
implementation
function TF.dep_00872230: Boolean; begin Result := False; end;
procedure TS.dep_007D5DDC(A, B: Single); begin end;
procedure TS.dep_007D31F8(A, B: Single); begin end;
procedure TS.dep_007D383C(A, B: Single); begin end;
procedure TS.sub_007D316C(A, B: Single);
begin
  if (F12C >= 0) and (F8.FAC <> 0) then dep_007D5DDC(A, B)
  else if (FEC = nil) or not FEC.dep_00872230 then dep_007D31F8(A, B)
  else dep_007D383C(A, B);
end;
end.

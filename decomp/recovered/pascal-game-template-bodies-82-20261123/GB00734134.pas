unit GB00734134;
interface
type
TA = class(TObject)
  procedure dep_005B4788(V: Integer);
  procedure dep_005B4774(V: Integer);
end;
TB = class(TObject)
  Pad: array[0..$174-5] of Byte;
  F174: Integer;
end;
TX = class(TObject)
  Pad: array[0..$13C-5] of Byte;
  F13C: Integer;
  procedure sub_00734134(A: TA; B: TB);
end;
implementation
procedure TA.dep_005B4788(V: Integer); begin end;
procedure TA.dep_005B4774(V: Integer); begin end;
procedure TX.sub_00734134(A: TA; B: TB);
begin
  if F13C > 0 then begin
    if B = nil then A.dep_005B4788(0)
    else A.dep_005B4788(B.F174);
  end else begin
    if B = nil then A.dep_005B4774(0)
    else A.dep_005B4774(B.F174);
  end;
end;
end.

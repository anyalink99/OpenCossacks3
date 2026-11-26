unit GB004CD2F4;
interface
type
TM = record A: array[0..15] of Single; end;
PM = ^TM;
TX = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: TX;
  function dep_004CA480: PM;
  procedure dep_004CA360(R: PM);
  procedure sub_004CD2F4(R: PM);
end;
procedure dep_004A25C4(A, B, R: PM);
procedure dep_004A3418(R: PM);
implementation
function TX.dep_004CA480: PM; begin Result := nil; end;
procedure TX.dep_004CA360(R: PM); begin end;
procedure dep_004A25C4(A, B, R: PM); begin end;
procedure dep_004A3418(R: PM); begin end;
procedure TX.sub_004CD2F4(R: PM);
var P: TX;
begin

  Self := Self; Self := Self; Self := Self;
  R := R;
  P := FB4;
  if P <> nil then begin
    dep_004A25C4(P.dep_004CA480, dep_004CA480, R);
    dep_004A3418(R);
  end else
    dep_004CA360(R);
end;
end.

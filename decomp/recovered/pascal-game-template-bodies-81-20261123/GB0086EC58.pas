unit GB0086EC58;
interface
type
TI = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: Integer;
  F3C: Integer;
  procedure dep_0086E588(A, B: Integer);
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TPArr = array[0..0] of PIArr;
PPArr = ^TPArr;
TX = class(TObject)
  F4: PPArr;
  F8: Integer;
  FC: Boolean;
  function dep_0086EAD0: Integer;
  procedure sub_0086EC58(I: Integer; P: Integer);
end;
implementation
procedure TI.dep_0086E588(A, B: Integer); begin end;
function TX.dep_0086EAD0: Integer; begin Result := 0; end;
procedure TX.sub_0086EC58(I: Integer; P: Integer);
var J: Integer;
begin
  if (I >= 0) and (I < dep_0086EAD0) then
    for J := 0 to dep_0086EAD0 - 1 do begin
      if F4^[I]^[J] <> nil then F4^[I]^[J].dep_0086E588(P, F4^[I]^[J].F38);
      if F4^[J]^[I] <> nil then F4^[J]^[I].dep_0086E588(F4^[I]^[J].F3C, P);
    end;
  FC := True;
end;
end.

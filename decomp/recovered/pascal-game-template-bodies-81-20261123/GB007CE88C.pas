unit GB007CE88C;
interface
type
TL = class(TObject)
  function dep_00859110: Integer;
  procedure dep_00858E88(O: TL);
end;
TX = class(TObject)
  Pad0: array[0..$194-5] of Byte;
  F194: TL;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007CE88C;
end;
implementation
function TL.dep_00859110: Integer; begin Result := 0; end;
procedure TL.dep_00858E88(O: TL); begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007CE88C;
var I: Integer; C: TX;
begin
  if (F194 <> nil) and (F194.dep_00859110 > 0) then
    for I := 1 to dep_004C9D90 - 1 do begin
      C := dep_004C9D70(I);
      if (C.F194 <> nil) and (C.F194.dep_00859110 = F194.dep_00859110) then begin
        C.F194.dep_00858E88(F194);
        C.sub_007CE88C;
      end;
    end;
end;
end.

unit GB006053D4;
interface
type
TE = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: Single;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00604B34(I: Integer): TE;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Pointer;
  function sub_006053D4: Boolean;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00604B34(I: Integer): TE; begin Result := nil; end;
function TX.sub_006053D4: Boolean;
var I: Integer;
begin
  Result := True;
  repeat
  if TL(F14).dep_00425DDC < 2 then
    Result := False
  else
    for I := 0 to TL(F14).dep_00425DDC - 1 do
      if Abs(TL(F14).dep_00604B34(I).F3C) < 0.01 then begin
        Result := False;
        Break;
      end;
  until True;
end;
end.

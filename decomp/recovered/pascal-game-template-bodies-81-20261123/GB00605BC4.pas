unit GB00605BC4;
interface
type
TL = class(TObject)
  function dep_0060590C(A: Integer): TObject;
  procedure dep_00605938(A: Integer);
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  Pad: array[0..$C-4-1] of Byte;
  FC: TL;
  F10: Integer;
  F14: Integer;
  function dep_00605D08: Pointer;
  function sub_00605BC4(A: Integer): Pointer;
end;
implementation
function TL.dep_0060590C(A: Integer): TObject; begin Result := nil; end;
procedure TL.dep_00605938(A: Integer); begin end;
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00605D08: Pointer; begin Result := nil; end;
function TX.sub_00605BC4(A: Integer): Pointer;
begin
  Self := Self; Self := Self; Self := Self;
  Result := nil;
  if (A >= 0) and (A < FC.dep_00425DDC) and (A >= 0) then
  begin
    FC.dep_0060590C(A).Free;
    FC.dep_00605938(A);
    if F14 < 0 then Exit;
    if A = 0 then
    begin
      if FC.dep_00425DDC > 0 then F14 := 0 else F14 := -1;
    end
    else if A = FC.dep_00425DDC then
    begin
      Dec(A);
      F14 := A;
    end
    else
      F14 := A;
    Result := dep_00605D08;
  end;
end;
end.

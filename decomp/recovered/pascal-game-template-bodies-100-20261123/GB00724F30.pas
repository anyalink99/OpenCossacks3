unit GB00724F30;
interface
type
TE = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Pointer;
  FC: Single;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_005777D0(I: Integer): TE;
end;
TX = class(TObject)
  function dep_007281BC: Single;
  function sub_00724F30(L: TL): Pointer;
end;
implementation
function TL.dep_005777D0(I: Integer): TE; begin Result := nil; end;
function TX.dep_007281BC: Single; begin Result := 0; end;
function TX.sub_00724F30(L: TL): Pointer;
var R, S: Single; I: Integer;
begin
  if L.FC = 0 then begin
    Result := nil;
    Exit;
  end;
  S := 0;
  for I := 0 to L.FC - 1 do
    S := S + L.dep_005777D0(I).FC;
  if S = 0 then begin
    Result := L.dep_005777D0(0).F8;
    Exit;
  end;
  R := dep_007281BC * S;
  S := 0;
  for I := 0 to L.FC - 1 do begin
    S := S + L.dep_005777D0(I).FC;
    if S > R then Break;
  end;
  Result := L.dep_005777D0(I).F8;
end;
end.

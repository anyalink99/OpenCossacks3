unit GB0080827C;
interface
type
TI = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
  Pad1: array[0..$3C-$C-1] of Byte;
  F3C: Single;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_00806914(I: Integer): TI;
end;
TP = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TL;
end;
TX = class(TObject)
  function dep_008096DC(N: Integer): Integer;
  function dep_00809634: Single;
  function sub_0080827C(P: TP): TI;
end;
implementation
function TL.dep_00806914(I: Integer): TI; begin Result := nil; end;
function TX.dep_008096DC(N: Integer): Integer; begin Result := 0; end;
function TX.dep_00809634: Single; begin Result := 0; end;
function TX.sub_0080827C(P: TP): TI;
var
  T, S: Single;
  L: TL;
  I: Integer;
begin
  L := P.F2C;
  S := 0;
  for I := 0 to L.FC - 1 do
    S := S + L.dep_00806914(I).F3C;
  if S = 0 then
    Result := L.dep_00806914(dep_008096DC(L.FC))
  else begin
    T := dep_00809634 * S;
    S := 0;
    for I := 0 to L.FC - 1 do begin
      S := S + L.dep_00806914(I).F3C;
      if S >= T then begin
        Result := L.dep_00806914(I);
        Break;
      end;
    end;
  end;
  if Result.F8 = 0 then begin
    Result := nil;
    for I := 0 to L.FC - 1 do
      if L.dep_00806914(I).F8 <> 0 then begin
        Result := L.dep_00806914(I);
        Break;
      end;
  end;
end;
end.

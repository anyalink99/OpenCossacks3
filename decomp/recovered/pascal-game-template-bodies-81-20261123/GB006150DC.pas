unit GB006150DC;
//SYM TX.sub_006150DC
interface
type
TI = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; end;
TL = class(TObject)
  function dep_007745D0: Integer;
  function dep_007745B0(I: Integer): TI;
end;
TW = class(TObject) Pad0: array[0..$2BC-5] of Byte; F2BC: TL; end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
  function dep_004CC5C8: Integer;
  function sub_006150DC: TI;
end;
var
  dep_008FC414: ^Integer;
function dep_00710248(A: Integer): TW;
implementation
function TL.dep_007745D0: Integer; begin Result := 0; end;
function TL.dep_007745B0(I: Integer): TI; begin Result := nil; end;
function TX.dep_004CC5C8: Integer; begin Result := 0; end;
function dep_00710248(A: Integer): TW; begin Result := nil; end;
function TX.sub_006150DC: TI;
var L: TL;
begin
  L := dep_00710248(dep_008FC414^).F2BC;
  if F18 = -1 then begin
    Result := nil;
    Exit;
  end;
  if (F18 >= 0) and (F18 < L.dep_007745D0) and (L.dep_007745B0(F18) <> nil) and
     (L.dep_007745B0(F18).F8 = dep_004CC5C8) then
    Result := L.dep_007745B0(F18)
  else begin
    Result := nil;
    F18 := -1;
  end;
end;
end.

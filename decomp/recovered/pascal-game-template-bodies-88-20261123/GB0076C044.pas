unit GB0076C044;
interface
type
TPA = array[0..0] of Pointer;
PPA = ^TPA;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PPA;
  FC: Integer;
end;
TE = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Pointer;
end;
TEA = array[0..0] of TE;
PEA = ^TEA;
TL2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PEA;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$384-5] of Byte;
  F384: TL;
  Pad1: array[0..3] of Byte;
  F38C: TL2;
  function dep_0076BFE4(A, P: Pointer): Boolean;
  function sub_0076C044(P: Pointer): Boolean;
end;
implementation
function TX.dep_0076BFE4(A, P: Pointer): Boolean; begin Result := False; end;
function TX.sub_0076C044(P: Pointer): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to F384.FC - 1 do begin
    if F384.F8^[I] = P then
      Result := True
    else
      Result := dep_0076BFE4(TObject(F384.F8^[I]), P);
    if Result then Break;
  end;
  if not Result then
    for I := 0 to F38C.FC - 1 do begin
      if P = F38C.F8^[I].F8 then
        Result := True
      else
        Result := dep_0076BFE4(F38C.F8^[I].F8, P);
      if Result then Break;
    end;
end;
end.

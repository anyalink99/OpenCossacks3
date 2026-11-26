unit GB00572184;
interface
type
TProc = procedure(P: Pointer); cdecl;
PProc = ^TProc;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  Pad1: array[0..$28-$14-1] of Byte;
  F28: Integer;
  Pad2: array[0..$328-$2C-1] of Byte;
  F328: Boolean;
  F329: Boolean;
  F32A: Boolean;
  function dep_0057230C: Integer;
  function sub_00572184: Integer;
end;
var dep_008FC574: ^Pointer;
procedure dep_00412B18(var Obj);
implementation
function TX.dep_0057230C: Integer; begin Result := 0; end;
procedure dep_00412B18(var Obj); begin end;
function TX.sub_00572184: Integer;
begin
  Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result; Result := Result;
  Result := dep_0057230C;
  if not F328 then begin
    TProc(Integer(dep_008FC574^) + 0)(@F28);
    if F32A then begin
      F32A := False;
      dep_00412B18(F10);
    end else
      F10 := nil;
  end;
end;
end.

unit GB00565734;
interface
type
TI = class(TObject)
  Pad0: array[0..$68-5] of Byte;
  F68: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14C-5] of Byte;
  F14C: Integer;
  Pad1: array[0..$15C-$150-1] of Byte;
  F15C: Integer;
  F160: Integer;
  Pad2: array[0..$170-$164-1] of Byte;
  F170: TI;
  function dep_00565688(A, B: Integer): Boolean;
  function dep_00565958(A, B: Integer): TI;
  function sub_00565734: TI;
end;
implementation
function TX.dep_00565688(A, B: Integer): Boolean; begin Result := False; end;
function TX.dep_00565958(A, B: Integer): TI; begin Result := nil; end;
function TX.sub_00565734: TI;
begin
  if (F170 = nil) and dep_00565688(F15C, F160) then begin
    F170 := dep_00565958(F15C, F160);
    F14C := F170.F68;
  end;
  Result := F170;
end;
end.

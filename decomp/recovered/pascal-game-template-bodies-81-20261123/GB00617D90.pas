unit GB00617D90;
//SYM TX.sub_00617D90
interface
type
TC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  function dep_00616DD8: Boolean;
end;
TX = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(I: Integer): TC;
  function sub_00617D90: Boolean;
end;
implementation
function TC.dep_00616DD8: Boolean; begin Result := False; end;
function TX.dep_00617E80: Integer; begin Result := 0; end;
function TX.dep_00617E14(I: Integer): TC; begin Result := nil; end;
function TX.sub_00617D90: Boolean;
var Op: Byte; I: Integer; C: TC;
begin
  Result := True;
  Op := 0;
  for I := 0 to dep_00617E80 - 1 do begin
    C := dep_00617E14(I);
    case Op of
      0: Result := Result and C.dep_00616DD8;
      1: Result := Result or C.dep_00616DD8;
    end;
    Op := C.F8;
  end;
end;
end.

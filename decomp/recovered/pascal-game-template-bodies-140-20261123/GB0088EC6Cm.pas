unit GB0088EC6Cm;
interface
type
TX = class(TObject)
  Pad: array[4..$9B] of Byte;
  F9C: Pointer;
  function sub_0088EC6C(Size: Integer): Pointer;
end;
var dep_008FB064: Boolean;
function dep_0088D934(Size: Integer): Pointer;
function dep_00402E7C(Size: Integer): Pointer;
implementation
function dep_0088D934(Size: Integer): Pointer; begin Result := nil; end;
function dep_00402E7C(Size: Integer): Pointer; begin Result := nil; end;
function TX.sub_0088EC6C(Size: Integer): Pointer;
var P, D: Pointer; DI: Integer; S: TX;
begin
  DI := Size;
  repeat
  D := P;
  DI := Size;
  S := Self;
  if dep_008FB064 then
    Result := dep_0088D934(Size)
  else begin
    Result := F9C;
    if Result = nil then begin
      P := dep_00402E7C(Size);
      F9C := P;
      Result := P;
    end;
  end;
  until True;
end;
end.

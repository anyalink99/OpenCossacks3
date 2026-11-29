unit GB0051D174;
interface
type
IDSDebugger = interface(IUnknown)
  procedure M1;
  procedure M2;
  procedure M3(O: TObject);
end;
TDC = class(TObject)
  constructor dep_0051B6FC(A, B: Integer; C, D: Pointer);
end;
TDCC = class of TDC;
function dep_0051B6E8: IDSDebugger;
procedure sub_0051D174(A, B: Integer); stdcall;
var dep_0051B608: TDCC;
implementation
constructor TDC.dep_0051B6FC(A, B: Integer; C, D: Pointer); begin end;
function dep_0051B6E8: IDSDebugger; begin Result := nil; end;
procedure sub_0051D174(A, B: Integer); stdcall;
var O: TDC;
begin
  A := A;
  if dep_0051B6E8 <> nil then begin
    O := dep_0051B608.dep_0051B6FC(A, B, nil, nil);
    try
      dep_0051B6E8.M3(O);
    finally
      O.Free;
    end;
  end;
end;
end.

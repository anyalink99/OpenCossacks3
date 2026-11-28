unit GB0051D0C4;
// sym: sub_0051D0C4
// keep: ["TC0051B608"]
interface
type
IDSDebugger = interface
  procedure dep_M1(W: TObject);
  procedure dep_M2(W: TObject);
end;
TC0051B608 = class(TObject)
  constructor dep_0051B6FC(A, B, C, D: Integer);
end;
function dep_0051B6E8: IDSDebugger;
procedure sub_0051D0C4(A, B: Integer); stdcall;
implementation
constructor TC0051B608.dep_0051B6FC(A, B, C, D: Integer); begin end;
function dep_0051B6E8: IDSDebugger; begin Result := nil; end;
procedure sub_0051D0C4(A, B: Integer); stdcall;
var W: TC0051B608;
begin
  A := A;
  if dep_0051B6E8 <> nil then
  begin
    W := TC0051B608.dep_0051B6FC(A, B, 0, 0);
    try
      dep_0051B6E8.dep_M1(W);
    finally
      W.Free;
    end;
  end;
end;
end.

unit GB0051D010;
interface
type
IDSDebugger = interface
  procedure M0;
  procedure M1(O: TObject);
end;
TC0051B608 = class(TObject)
  constructor dep_0051B6FC(A, B, C, D: Integer);
end;
function dep_0051B6E8: IDSDebugger;
procedure sub_0051D010(P1, P2, P3, P4: Integer); stdcall;
implementation
constructor TC0051B608.dep_0051B6FC(A, B, C, D: Integer); begin end;
function dep_0051B6E8: IDSDebugger; begin Result := nil; end;
procedure sub_0051D010(P1, P2, P3, P4: Integer); stdcall;
var
  O: TC0051B608;
begin
  P1 := P1;
  if dep_0051B6E8 <> nil then
  begin
    O := TC0051B608.dep_0051B6FC(P1, P2, P3, P4);
    try
      dep_0051B6E8.M1(O);
    finally
      O.Free;
    end;
  end;
end;
end.

unit GB006BE410;
interface
type TC006BCC38 = class(TObject)
  procedure dep_006BCEC4(A: Pointer; N: Integer);
  procedure dep_006BE3A8(var S: string);
end;
procedure sub_006BE410(A: Pointer; N: Integer; var S: string);
implementation
procedure TC006BCC38.dep_006BCEC4(A: Pointer; N: Integer); begin end;
procedure TC006BCC38.dep_006BE3A8(var S: string); begin end;
procedure sub_006BE410(A: Pointer; N: Integer; var S: string);
var O: TC006BCC38;
begin
  if (A = nil) or (N <= 0) then
    S := ''
  else begin
    O := TC006BCC38.Create;
    try
      O.dep_006BCEC4(A, N);
      O.dep_006BE3A8(S);
    finally
      O.Free;
    end;
  end;
end;
end.

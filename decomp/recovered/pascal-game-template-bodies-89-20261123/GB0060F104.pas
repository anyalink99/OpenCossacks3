unit GB0060F104;
{$G+}
interface
uses GC0060F104;
function dep_004A6E54(A, Lo, Hi: Integer): Integer;
procedure sub_0060F104(A: Integer); stdcall;
var dep_009044D0: array[0..255] of WideString;
implementation
function dep_004A6E54(A, Lo, Hi: Integer): Integer; begin Result := 0; end;
procedure sub_0060F104(A: Integer); stdcall;
begin
  A := dep_004A6E54(A, 0, 255);
  dep_009044D0[A] := dep_008F27EC;
end;
end.

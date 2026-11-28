unit GB0060F1F8;
interface
var dep_009044D0: array[0..255] of WideString;
function sub_0060F1F8(A, B, C: Integer; P: Integer): Integer;
implementation
function dep_004A6E54(V, Lo, Hi: Integer): Integer; begin Result := 0; end;
function sub_0060F1F8(A, B, C: Integer; P: Integer): Integer;
begin
  Result := Length(dep_009044D0[dep_004A6E54(Integer(P) * 1, 0, 255)]);
end;
end.

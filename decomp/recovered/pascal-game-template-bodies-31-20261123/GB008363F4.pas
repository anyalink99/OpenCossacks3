unit GB008363F4;
interface
type
TW008363F4_0 = class;
TV008363F4 = class;
TW008363F4_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV008363F4 = class(TObject)
  procedure dep_0083616C;
  function dep_008360E0(P0: Integer): Integer;
  procedure sub_008363F4(A: TW008363F4_0);
end;
procedure dep_0083675C(P0: Integer; P1: Integer);
implementation
function TW008363F4_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW008363F4_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV008363F4.dep_0083616C;
begin end;
function TV008363F4.dep_008360E0(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_0083675C(P0: Integer; P1: Integer);
begin end;
procedure TV008363F4.sub_008363F4(A: TW008363F4_0);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  dep_0083616C;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
dep_0083675C(dep_008360E0(0), A.dep_00895D5C(I1));
end;
end;
end.

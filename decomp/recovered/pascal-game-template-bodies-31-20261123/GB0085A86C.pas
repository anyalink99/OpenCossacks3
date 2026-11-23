unit GB0085A86C;
interface
type TD00859958 = class(TObject) constructor dep_00859958; end; TD00859958C = class of TD00859958;
type
TW0085A86C_0 = class;
TV0085A86C = class;
TW0085A86C_2 = class;
TW0085A86C_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV0085A86C = class(TObject)
  F4: TW0085A86C_2;
  procedure dep_0085A858;
  procedure sub_0085A86C(A: TW0085A86C_0);
end;
TW0085A86C_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_00857E00: TD00859958C;
procedure dep_0085A2A0(P0: TObject; P1: Integer);
implementation
constructor TD00859958.dep_00859958;
begin end;
function TW0085A86C_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW0085A86C_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV0085A86C.dep_0085A858;
begin end;
procedure TW0085A86C_2.dep_0089DD90(P0: TObject);
begin end;
procedure dep_0085A2A0(P0: TObject; P1: Integer);
begin end;
procedure TV0085A86C.sub_0085A86C(A: TW0085A86C_0);
var L0: Integer; I1: Integer; L2: TD00859958;
begin
  if A = nil then Exit;
  dep_0085A858;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_00857E00.dep_00859958;
dep_0085A2A0(L2, A.dep_00895D5C(I1));
F4.dep_0089DD90(L2);
end;
end;
end.

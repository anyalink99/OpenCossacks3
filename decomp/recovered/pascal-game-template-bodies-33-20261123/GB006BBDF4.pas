unit GB006BBDF4;
interface
type
TW006BBDF4_0 = class;
TW006BBDF4_1 = class;
TW006BBDF4_2 = class;
TW006BBDF4_3 = class;
TW006BBDF4_0 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Integer;
end;
TW006BBDF4_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBDF4_2;
end;
TW006BBDF4_2 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW006BBDF4_3;
  function dep_007101F0: TW006BBDF4_0;
  function dep_00710280: Integer;
end;
TW006BBDF4_3 = class(TObject)
  procedure dep_0083524C(P0: Integer);
end;
TV006BBDF4 = class(TObject) procedure sub_006BBDF4(A: Integer; B: Integer; S0: Byte); end;
function dep_00705944: TW006BBDF4_1;
implementation
function TW006BBDF4_2.dep_007101F0: TW006BBDF4_0;
begin Result := nil; end;
function TW006BBDF4_2.dep_00710280: Integer;
begin Result := 0; end;
procedure TW006BBDF4_3.dep_0083524C(P0: Integer);
begin end;
function dep_00705944: TW006BBDF4_1;
begin Result := nil; end;
procedure TV006BBDF4.sub_006BBDF4(A: Integer; B: Integer; S0: Byte);
begin
  if S0 <> 0 then begin
dep_00705944.F4C.F88.dep_0083524C(dep_00705944.F4C.dep_007101F0.FC0);
end else begin
dep_00705944.F4C.F88.dep_0083524C(dep_00705944.F4C.dep_00710280);
end;
end;
end.

unit GB006BBD68;
interface
type
TW006BBD68_0 = class;
TW006BBD68_1 = class;
TW006BBD68_2 = class;
TW006BBD68_3 = class;
TW006BBD68_0 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW006BBD68_1;
end;
TW006BBD68_1 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW006BBD68_2;
  function dep_00710280: Integer;
  function dep_007101F0: TW006BBD68_3;
end;
TW006BBD68_2 = class(TObject)
  procedure dep_0083524C(P0: Integer);
end;
TW006BBD68_3 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Integer;
end;
TV006BBD68 = class(TObject) procedure sub_006BBD68(A: Integer; B: Integer; S0: Byte); end;
function dep_00705944: TW006BBD68_0;
implementation
function TW006BBD68_1.dep_00710280: Integer;
begin Result := 0; end;
function TW006BBD68_1.dep_007101F0: TW006BBD68_3;
begin Result := nil; end;
procedure TW006BBD68_2.dep_0083524C(P0: Integer);
begin end;
function dep_00705944: TW006BBD68_0;
begin Result := nil; end;
procedure TV006BBD68.sub_006BBD68(A: Integer; B: Integer; S0: Byte);
begin
  if S0 <> 0 then begin
dep_00705944.F4C.F88.dep_0083524C(dep_00705944.F4C.dep_00710280);
end else begin
dep_00705944.F4C.F88.dep_0083524C(dep_00705944.F4C.dep_007101F0.FC0);
end;
end;
end.

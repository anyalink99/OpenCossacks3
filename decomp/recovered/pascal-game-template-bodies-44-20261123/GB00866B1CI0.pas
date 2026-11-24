unit GB00866B1CI0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV00866B1C = class;
TW00866B1C_1 = class;
TW00866B1C_2 = class;
TV00866B1C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00866B1C_1;
  function dep_00866E6C(P0: Integer): Integer;
  procedure sub_00866B1C;
end;
TW00866B1C_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  Pad1: array[0..23] of Byte;
  F24: Integer;
  procedure dep_004A96C4;
end;
TW00866B1C_2 = class(TObject)

end;
function dep_00705944: Integer;
procedure dep_0070D8D4(P0: Integer; P1: Integer; P2: TObject);
procedure dep_00402EAC(P0: TObject);
implementation
function TV00866B1C.dep_00866E6C(P0: Integer): Integer;
begin Result := 0; end;
procedure TW00866B1C_1.dep_004A96C4;
begin end;
function dep_00705944: Integer;
begin Result := 0; end;
procedure dep_0070D8D4(P0: Integer; P1: Integer; P2: TObject);
begin end;
procedure dep_00402EAC(P0: TObject);
begin end;
procedure TV00866B1C.sub_00866B1C;
var I1: Integer;
begin
  if FC = nil then Exit;
  for I1 := 0 to ((FC.F8) - 1) do begin
if Pointer(TW00866B1C_2(PA4(FC.F24)^[I1])) <> nil then begin
dep_0070D8D4(dep_00705944, dep_00866E6C(I1), TW00866B1C_2(PA4(FC.F24)^[I1]));
dep_00402EAC(TW00866B1C_2(PA4(FC.F24)^[I1]));
TW00866B1C_2(PA4(FC.F24)^[I1]) := nil;
end;
end;
  FC.dep_004A96C4;
end;
end.

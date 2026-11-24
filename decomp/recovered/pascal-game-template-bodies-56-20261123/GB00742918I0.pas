unit GB00742918I0;
interface
type
TW00742918_0 = class;
TV00742918 = class;
TW00742918_2 = class;
TW00742918_3 = class;
TW00742918_4 = class;
TW00742918_5 = class;
TW00742918_6 = class;
TW00742918_0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Integer;
end;
TV00742918 = class(TObject)
  Pad0: array[0..207] of Byte;
  FD4: Byte;
  Pad1: array[0..26] of Byte;
  FF0: TW00742918_4;
  Pad2: array[0..19] of Byte;
  F108: TW00742918_0;
  Pad3: array[0..35] of Byte;
  F130: TW00742918_2;
  Pad4: array[0..1] of Byte;
  F136: Boolean;
  F137: Byte;
  function dep_007406D0: Integer;
  function dep_00742070: TW00742918_6;
  procedure dep_0073FD54;
  procedure dep_0074155C(P0: Byte);
  procedure sub_00742918;
end;
TW00742918_2 = class(TObject)
  procedure V0; virtual;
  procedure V1(P0: Integer); virtual;
  procedure V2(P0: TObject); virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  function dep_0079AF6C: Integer;
end;
TW00742918_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW00742918_5;
end;
TW00742918_4 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW00742918_3;
end;
TW00742918_5 = class(TObject)

end;
TW00742918_6 = class(TObject)
  Pad0: array[0..187] of Byte;
  FC0: Pointer;
  FC4: TV00742918;
end;
TC007AF5E8 = class(TW00742918_5) end;
function dep_007B1F4C(P0: TObject): Integer;
procedure dep_007700A0(P0: Integer);
procedure dep_0073EFCC;
procedure dep_00795D20(P0: TObject);
procedure dep_00795CCC(P0: TObject; P1: Integer);
implementation
function TV00742918.dep_007406D0: Integer;
begin Result := 0; end;
function TV00742918.dep_00742070: TW00742918_6;
begin Result := nil; end;
procedure TV00742918.dep_0073FD54;
begin end;
procedure TV00742918.dep_0074155C(P0: Byte);
begin end;
procedure TW00742918_2.V0;
begin end;
procedure TW00742918_2.V1(P0: Integer);
begin end;
procedure TW00742918_2.V2(P0: TObject);
begin end;
procedure TW00742918_2.V3;
begin end;
procedure TW00742918_2.V4;
begin end;
procedure TW00742918_2.V5;
begin end;
function TW00742918_2.dep_0079AF6C: Integer;
begin Result := 0; end;
function TW00742918_3.dep_0089DF30(P0: Integer): TW00742918_5;
begin Result := nil; end;
function dep_007B1F4C(P0: TObject): Integer;
begin Result := 0; end;
procedure dep_007700A0(P0: Integer);
begin end;
procedure dep_0073EFCC;
begin end;
procedure dep_00795D20(P0: TObject);
begin end;
procedure dep_00795CCC(P0: TObject; P1: Integer);
begin end;
procedure TV00742918.sub_00742918;
var I1: Integer; T0: TW00742918_6;
begin
  F130.V1(F108.F48);
  F130.V5;
  for I1 := ((FF0.F8.FC) - 1) downto 0 do begin
if ((FF0.F8.dep_0089DF30(I1) is TC007AF5E8)) and (dep_007B1F4C(FF0.F8.dep_0089DF30(I1)) > 0) then begin
F130.V2(FF0.F8.dep_0089DF30(I1));
end;
end;
  dep_007700A0(dep_007406D0);
  if F130.dep_0079AF6C > 0 then begin
T0 := dep_00742070;
T0.FC4 := Self;
T0.FC0 := @dep_0073EFCC;
if F136 then begin
dep_00795D20(dep_00742070);
end else begin
dep_00795CCC(dep_00742070, 0);
end;
FD4 := 2;
F137 := 1;
dep_0073FD54;
Exit;
end;
  FD4 := 0;
  dep_0074155C(2);
end;
end.

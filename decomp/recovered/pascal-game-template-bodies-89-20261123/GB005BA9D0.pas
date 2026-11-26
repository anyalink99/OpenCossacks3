unit GB005BA9D0;
interface
type
TF10 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Integer;
  F68: Integer;
  F6C: Integer;
  F70: Integer;
  S74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
  procedure dep_005B2808(B: Boolean);
end;
T20 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Pointer;
end;
T14 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
end;
TL = class(TObject)
  procedure dep_005B4544(I: Integer);
  procedure dep_005B426C(P: Pointer; I: Integer; F: TF10);
  procedure dep_005B3D2C;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: TF10;
  F14: T14;
  F18: Integer;
  F1C: Integer;
  F20: T20;
  procedure sub_005BA9D0;
end;
function dep_005B3D08: TL;
implementation
procedure TF10.dep_005B27CC(B: Boolean); begin end;
procedure TF10.dep_005B2808(B: Boolean); begin end;
procedure T14.V0; begin end;
procedure T14.V1; begin end;
procedure T14.V2; begin end;
procedure T14.V3; begin end;
procedure T14.V4; begin end;
procedure T14.V5; begin end;
procedure T14.V6; begin end;
procedure T14.V7; begin end;
procedure T14.V8; begin end;
procedure T14.V9; begin end;
procedure T14.V10; begin end;
procedure T14.V11; begin end;
procedure T14.V12; begin end;
procedure T14.V13; begin end;
procedure T14.V14; begin end;
procedure T14.V15; begin end;
procedure T14.V16; begin end;
procedure T14.V17; begin end;
procedure T14.V18; begin end;
procedure T14.V19; begin end;
procedure TL.dep_005B4544(I: Integer); begin end;
procedure TL.dep_005B426C(P: Pointer; I: Integer; F: TF10); begin end;
procedure TL.dep_005B3D2C; begin end;
function dep_005B3D08: TL; begin Result := nil; end;
procedure TX.sub_005BA9D0;
var L: TL;
begin
  F14.V19;
  L := nil;
  try
    L := dep_005B3D08;
    L.dep_005B4544(1);
    F10.S74 := '255.255.255.255';
    F10.dep_005B27CC(True);
    F10.dep_005B2808(True);
    L.dep_005B426C(F20.F10, 0, F10);
    F10.dep_005B2808(False);
  finally
    L.dep_005B3D2C;
  end;
end;
end.

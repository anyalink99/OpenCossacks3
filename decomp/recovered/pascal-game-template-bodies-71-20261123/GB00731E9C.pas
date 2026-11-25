//binds {"GB00731E9C.TP00731E9C.Create": 7563912}
unit GB00731E9C;
interface
type
TWF4 = class(TObject)
  procedure dep_005B4544(N: Integer);
end;
TD0089DD0C = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
  F18: Boolean;
  constructor dep_0089DD0C;
  procedure dep_0089E0C8(N: Integer);
end;
TD0089DD0CC = class of TD0089DD0C;
TD008958C4 = class(TObject)
  constructor dep_008958C4(AOwner: TObject);
end;
TD008958C4C = class of TD008958C4;
TP00731E9C = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV00731E9C = class(TP00731E9C)
  Pad0: array[0..$EF] of Byte;
  FF4: TWF4;
  FF8: TD0089DD0C;
  FFC: TD0089DD0C;
  Pad1: array[0..7] of Byte;
  F108: Double;
  Pad2: array[0..$1B] of Byte;
  F12C: TObject;
  Pad3: Byte;
  F131: Boolean;
  F132: Boolean;
  F133: Boolean;
  F134: TD008958C4;
  F138: TD0089DD0C;
  F13C: Integer;
  F140: Integer;
  F144: Integer;
  F148: AnsiString;
  constructor Create(AOwner: TObject);
end;
var dep_0089D1DC: TD0089DD0CC; dep_00894DBC: TD008958C4C;
  dep_008FA514, dep_008FA518, dep_008FA51C: Integer;
function dep_005B3D08: TWF4;
function dep_0086E054: TObject;
implementation
procedure TWF4.dep_005B4544(N: Integer); begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
procedure TD0089DD0C.dep_0089E0C8(N: Integer); begin end;
constructor TD008958C4.dep_008958C4(AOwner: TObject); begin end;
constructor TP00731E9C.Create(AOwner: TObject); begin end;
function dep_005B3D08: TWF4; begin Result := nil; end;
function dep_0086E054: TObject; begin Result := nil; end;
constructor TV00731E9C.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  FF4 := dep_005B3D08;
  FF4.dep_005B4544($4B0);
  FF8 := dep_0089D1DC.dep_0089DD0C;
  FF8.F18 := False;
  FF8.dep_0089E0C8($8000);
  FF8.F14 := $1000;
  FFC := dep_0089D1DC.dep_0089DD0C;
  FFC.F18 := False;
  FFC.dep_0089E0C8($8000);
  FFC.F14 := $1000;
  F12C := dep_0086E054;
  F134 := dep_00894DBC.dep_008958C4(nil);
  F108 := 0;
  F132 := True;
  F131 := True;
  F133 := True;
  F138 := dep_0089D1DC.dep_0089DD0C;
  F138.F18 := False;
  F13C := dep_008FA514;
  F140 := dep_008FA518;
  F144 := dep_008FA51C;
  F148 := '';
end;
end.

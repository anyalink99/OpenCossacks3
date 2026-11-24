unit GB005DB2DC;
interface
type TD0082AAB4 = class(TObject) constructor dep_0082AAB4; end; TD0082AAB4C = class of TD0082AAB4;
type TD005D181C = class(TObject) constructor dep_005D181C; end; TD005D181CC = class of TD005D181C;
type
TV005DB2DC = class;
TP005DB2DC = class(TObject) constructor Create; end;
TV005DB2DC = class(TP005DB2DC)
  Pad0: array[0..155] of Byte;
  FA0: Integer;
  Pad1: array[0..43] of Byte;
  FD0: Boolean;
  FD1: Boolean;
  FD2: Boolean;
  FD3: Boolean;
  Pad2: array[0..107] of Byte;
  F140: TD0082AAB4;
  Pad3: array[0..3] of Byte;
  F148: TD005D181C;
  F14C: Boolean;
  F14D: Byte;
  Pad4: array[0..5] of Byte;
  F154: Byte;
  F155: Byte;
  Pad5: array[0..9] of Byte;
  F160: Boolean;
  F161: Boolean;
  F162: Boolean;
  procedure dep_005DAB28;
  constructor Create(A: Integer; S0: Integer);
end;
var dep_0082888C: TD0082AAB4C;
var dep_005D1230: TD005D181CC;
implementation
constructor TD005D181C.dep_005D181C;
begin end;
constructor TD0082AAB4.dep_0082AAB4;
begin end;
procedure TV005DB2DC.dep_005DAB28;
begin end;
constructor TP005DB2DC.Create;
begin end;
constructor TV005DB2DC.Create(A: Integer; S0: Integer);
begin
  inherited Create;
  F140 := dep_0082888C.dep_0082AAB4;
  FA0 := S0;
  dep_005DAB28;
  FD0 := True;
  FD1 := True;
  FD2 := False;
  FD3 := True;
  F148 := dep_005D1230.dep_005D181C;
  F14C := True;
  F14D := 1;
  F160 := True;
  F161 := False;
  F162 := False;
  F154 := 0;
  F155 := 0;
end;
end.

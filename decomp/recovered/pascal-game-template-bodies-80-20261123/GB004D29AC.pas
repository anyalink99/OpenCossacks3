unit GB004D29AC;
interface
type
TNE = procedure(Sender: TObject) of object;
TD004D0DE8 = class(TObject)
  Pad0: array[0..$158-4-1] of Byte;
  F158: TNE;
  F160: TNE;
  F168: TNE;
  constructor dep_004D0DE8(AOwner: TObject);
end;
TD004D0DE8C = class of TD004D0DE8;
TP004D29AC = class(TObject)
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
  procedure V13(Sender: TObject); virtual;
  procedure V14(Sender: TObject); virtual;
  constructor Create(AOwner: TObject);
end;
TV004D29AC = class(TP004D29AC)
  Pad0: array[0..$30-4-1] of Byte;
  F30: TD004D0DE8;
  F34: Integer;
  F38: Integer;
  procedure dep_004D2BA8(Sender: TObject);
  constructor Create(AOwner: TObject);
end;
var dep_004C8B5C: TD004D0DE8C;
implementation
constructor TD004D0DE8.dep_004D0DE8(AOwner: TObject); begin end;
procedure TP004D29AC.V0; begin end;
procedure TP004D29AC.V1; begin end;
procedure TP004D29AC.V2; begin end;
procedure TP004D29AC.V3; begin end;
procedure TP004D29AC.V4; begin end;
procedure TP004D29AC.V5; begin end;
procedure TP004D29AC.V6; begin end;
procedure TP004D29AC.V7; begin end;
procedure TP004D29AC.V8; begin end;
procedure TP004D29AC.V9; begin end;
procedure TP004D29AC.V10; begin end;
procedure TP004D29AC.V11; begin end;
procedure TP004D29AC.V12; begin end;
procedure TP004D29AC.V13(Sender: TObject); begin end;
procedure TP004D29AC.V14(Sender: TObject); begin end;
constructor TP004D29AC.Create(AOwner: TObject); begin end;
procedure TV004D29AC.dep_004D2BA8(Sender: TObject); begin end;
constructor TV004D29AC.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F34 := $100;
  F38 := $100;
  F30 := dep_004C8B5C.dep_004D0DE8(Self);
  F30.F158 := V13;
  F30.F160 := V14;
  F30.F168 := dep_004D2BA8;
end;
end.

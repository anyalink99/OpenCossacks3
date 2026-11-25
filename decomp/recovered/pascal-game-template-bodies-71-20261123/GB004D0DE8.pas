unit GB004D0DE8;
{$G+}
interface
uses GC004D0DE8;
type
TS = set of 0..15;
TP004D0DE8 = class(TObject)
  constructor Create;
end;
TD004D0B04 = class(TObject) constructor dep_004D0B04(AOwner: TObject); end; TD004D0B04C = class of TD004D0B04;
TD004E99CC = class(TObject) constructor dep_004E99CC(AOwner: TObject; const V: TR004D0DE8; A, B: Integer); end; TD004E99CCC = class of TD004E99CC;
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
TD0088ED9C = class(TObject) constructor dep_0088ED9C; end; TD0088ED9CC = class of TD0088ED9C;
{$A1}
TV004D0DE8 = class(TP004D0DE8)
  Pad0: array[0..19] of Byte;
  F18: TD0088ED9C;
  Pad1: array[0..7] of Byte;
  F24: TD0089DD0C;
  Pad2: array[0..231] of Byte;
  F110: Boolean;
  F111: Boolean;
  F112: Boolean;
  F113: Boolean;
  F114: Integer;
  F118: Single;
  F11C: TD004E99CC;
  F120: Boolean;
  F121: Boolean;
  F122: Boolean;
  F123: TS;
  F125: Boolean;
  Pad3: array[0..5] of Byte;
  F12C: TD004D0B04;
  Pad4: array[0..3] of Byte;
  F134: Boolean;
  F135: Boolean;
  F136: Boolean;
  F137: Boolean;
  F138: Byte;
  procedure dep_004D1870;
  constructor Create;
end;
{$A8}
var dep_004C88C0: TD004D0B04C; dep_004E6CA4: TD004E99CCC; dep_0089D1DC: TD0089DD0CC; dep_0088ED3C: TD0088ED9CC;
implementation
constructor TP004D0DE8.Create;
begin end;
constructor TD004D0B04.dep_004D0B04(AOwner: TObject);
begin end;
constructor TD004E99CC.dep_004E99CC(AOwner: TObject; const V: TR004D0DE8; A, B: Integer);
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TD0088ED9C.dep_0088ED9C;
begin end;
procedure TV004D0DE8.dep_004D1870;
begin end;
constructor TV004D0DE8.Create;
begin
  inherited Create;
  F12C := dep_004C88C0.dep_004D0B04(Self);
  F114 := Integer($FF00000F);
  F118 := 1.0;
  F11C := dep_004E6CA4.dep_004E99CC(Self, dep_008F58DC, 0, 0);
  F113 := True;
  F110 := True;
  F112 := True;
  F120 := False;
  F121 := False;
  F122 := False;
  F125 := False;
  F111 := False;
  F24 := dep_0089D1DC.dep_0089DD0C;
  F18 := dep_0088ED3C.dep_0088ED9C;
  F123 := [0, 2];
  F134 := False;
  F135 := False;
  F136 := False;
  F137 := False;
  F138 := 2;
  dep_004D1870;
end;
end.

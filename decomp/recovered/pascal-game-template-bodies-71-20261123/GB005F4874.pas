//binds {"GB005F4874.TP005F4874.Create": 8830860}
unit GB005F4874;
interface
type
TS = set of 0..7;
TP005F4874 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
TD004EED98 = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Boolean;
  F49: Boolean;
  constructor dep_004EED98(AOwner: TObject);
end; TD004EED98C = class of TD004EED98;
TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
TNotify = procedure(Sender: TObject) of object;
TW1 = class(TObject)
  Pad0: array[0..$B4-5] of Byte;
  FB4: Byte;
  FB5: Byte;
  Pad1: array[0..$C6-$B6-1] of Byte;
  FC6: Boolean;
  Pad2: array[0..$288-$C7-1] of Byte;
  F288: TNotify;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual;
  procedure V14(P: Pointer); virtual;
end;
TV005F4874 = class(TP005F4874)
  Pad0: array[0..$170-5] of Byte;
  F170: TS;
  Pad1: array[0..$268-$171-1] of Byte;
  F268: TD004EED98;
  F26C: TD004EED98;
  F270: TD00404544;
  F274: Integer;
  F278: Integer;
  F27C: Integer;
  F280: Integer;
  Pad2: array[0..$294-$284-1] of Byte;
  F294: Integer;
  Pad3: array[0..$2A8-$298-1] of Byte;
  F2A8: TW1;
  Pad4: array[0..3] of Byte;
  F2B0: TD0089DD0C;
  F2B4: Boolean;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual; procedure V19; virtual;
  procedure V20; virtual; procedure V21; virtual; procedure V22; virtual; procedure V23; virtual;
  procedure V24; virtual; procedure V25; virtual; procedure V26; virtual;
  function V27(C: TClass): TW1; virtual;
  procedure dep_005F4A6C(Sender: TObject);
  constructor Create(AOwner: TObject);
end;
var dep_0089D1DC: TD0089DD0CC; dep_004E8A78: TD004EED98C; dep_004229D8: TD00404544C; dep_005A80A8: TClass;
implementation
constructor TP005F4874.Create(AOwner: TObject);
begin end;
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD004EED98.dep_004EED98(AOwner: TObject); begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TW1.V0; begin end; procedure TW1.V1; begin end; procedure TW1.V2; begin end; procedure TW1.V3; begin end;
procedure TW1.V4; begin end; procedure TW1.V5; begin end; procedure TW1.V6; begin end; procedure TW1.V7; begin end;
procedure TW1.V8; begin end; procedure TW1.V9; begin end; procedure TW1.V10; begin end; procedure TW1.V11; begin end;
procedure TW1.V12; begin end; procedure TW1.V13; begin end; procedure TW1.V14(P: Pointer); begin end;
procedure TV005F4874.V0; begin end; procedure TV005F4874.V1; begin end; procedure TV005F4874.V2; begin end; procedure TV005F4874.V3; begin end;
procedure TV005F4874.V4; begin end; procedure TV005F4874.V5; begin end; procedure TV005F4874.V6; begin end; procedure TV005F4874.V7; begin end;
procedure TV005F4874.V8; begin end; procedure TV005F4874.V9; begin end; procedure TV005F4874.V10; begin end; procedure TV005F4874.V11; begin end;
procedure TV005F4874.V12; begin end; procedure TV005F4874.V13; begin end; procedure TV005F4874.V14; begin end; procedure TV005F4874.V15; begin end;
procedure TV005F4874.V16; begin end; procedure TV005F4874.V17; begin end; procedure TV005F4874.V18; begin end; procedure TV005F4874.V19; begin end;
procedure TV005F4874.V20; begin end; procedure TV005F4874.V21; begin end; procedure TV005F4874.V22; begin end; procedure TV005F4874.V23; begin end;
procedure TV005F4874.V24; begin end; procedure TV005F4874.V25; begin end; procedure TV005F4874.V26; begin end;
function TV005F4874.V27(C: TClass): TW1; begin Result := nil; end;
procedure TV005F4874.dep_005F4A6C(Sender: TObject); begin end;
constructor TV005F4874.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F2B0 := dep_0089D1DC.dep_0089DD0C;
  F268 := dep_004E8A78.dep_004EED98(nil);
  F268.F48 := False;
  F268.F49 := False;
  F26C := dep_004E8A78.dep_004EED98(nil);
  F26C.F48 := False;
  F26C.F49 := False;
  F170 := F170 + [0];
  F2B4 := False;
  F270 := dep_004229D8.dep_00404544;
  F274 := 8;
  F278 := 0;
  F27C := $D;
  F280 := -1;
  F294 := -1;
  F2A8 := V27(dep_005A80A8);
  F2A8.V14(nil);
  F2A8.FC6 := True;
  F2A8.F288 := dep_005F4A6C;
  F2A8.FB5 := 7;
  F2A8.FB4 := 4;
end;
end.

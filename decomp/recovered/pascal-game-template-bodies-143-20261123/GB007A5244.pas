unit GB007A5244;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TS16 = set of 0..15;
TObj = class Pad0: array[0..$19-5] of Byte; F19: Boolean;
  constructor dep_004A9B84; end;
TObjC = class of TObj;
TBase = class constructor dep_004CD22C(AOwner: TObject); end;
TL = class(TBase)
Pad0: array[0..227] of Byte; FE8: Integer; Pad1: array[0..259] of Byte; F1F0: Single; F1F4: Single; F1F8: Single; F1FC: Single; F200: Single; F204: Single; F208: Single; F20C: Single; F210: Single; 
F214: Single; F218: Single; F21C: Single; F220: Single; F224: Single; F228: Integer; F22C: Single; F230: Single; F234: Single; F238: Single; F23C: Single; F240: Single; F244: Single; F248: Single; 
F24C: Single; F250: Single; F254: Single; F258: Single; F25C: Single; F260: Single; F264: Single; F268: Single; F26C: Boolean; Pad2: array[0..2] of Byte; F270: TVec3; F27C: TVec3; 
Pad3: array[0..19] of Byte; F29C: TS16; Pad4: array[0..1] of Byte; F2A0: Integer; F2A4: Integer; F2A8: Integer; Pad5: array[0..3] of Byte; F2B0: Double; F2B8: Double; F2C0: Double; F2C8: Double; 
F2D0: Double; F2D8: Double; F2E0: Double; F2E8: Double; Pad6: array[0..3] of Byte; F2F4: TVec3; Pad7: array[0..23] of Byte; F318: Integer; F31C: Boolean; F31D: Boolean; Pad8: array[0..0] of Byte; 
F31F: Boolean; F320: Integer; F324: Integer; F328: Single; F32C: Single; F330: Integer; F334: TObj; F338: Single; F33C: Single; F340: Single; F344: Single; F348: Single; F34C: Boolean; 
Pad9: array[0..2] of Byte; F350: Single; F354: Single; F358: Single; F35C: Single; F360: Single; F364: Boolean; Pad10: array[0..2] of Byte; F368: Single; F36C: Single; F370: Single; F374: Single; 
F378: Single; F37C: Single; F380: Single; F384: Single; F388: Single; F38C: Single; F390: Single; F394: Single; F398: Single; F39C: Single; F3A0: Single; F3A4: Single; F3A8: Single; F3AC: Single; 
F3B0: Single; F3B4: Integer; F3B8: Integer; F3BC: Boolean; Pad11: array[0..2] of Byte; F3C0: Single; F3C4: Single; F3C8: Single; F3CC: Single; F3D0: Integer; 
  function dep_007A6240: Integer;
  function dep_007A6258: Integer;
  procedure dep_007A5728;
  constructor sub_007A5244(AOwner: TObject);
end;
var dep_008FC834: PVec3; dep_008FBA84: PVec3; dep_004A89AC: TObjC;
implementation
constructor TObj.dep_004A9B84; begin end;
constructor TBase.dep_004CD22C(AOwner: TObject); begin end;
function TL.dep_007A6240: Integer; begin Result := 0; end;
function TL.dep_007A6258: Integer; begin Result := 0; end;
procedure TL.dep_007A5728; begin end;
constructor TL.sub_007A5244(AOwner: TObject);

begin
  inherited dep_004CD22C(AOwner);
  FE8 := 0; F26C := False;
  F2B0 := 0; F2B8 := 0; F2C0 := 0; F2C8 := 0; F2D0 := 0; F2D8 := 0; F2E0 := 0; F2E8 := 0;
  F1F0 := -(dep_007A6240 / 2 - 0);
  F1F4 := dep_007A6240 / 2 - 0;
  F1F8 := -(dep_007A6258 / 2 - 0);
  F1FC := dep_007A6258 / 2 - 0;
  F200 := 0.1; F204 := 10; F20C := 10; F208 := 0.5; F210 := 1;
  F270 := dep_008FC834^; F27C := dep_008FC834^; F2F4 := dep_008FBA84^;
  F218 := 8; F214 := 0.1; F21C := 0.2; F220 := -0.2; F224 := 2; F228 := 500;
  F22C := 0.05; F230 := 0.05; F234 := 0.05; F238 := 0.05; F23C := 0.05; F240 := 0.05; F244 := 0.05; F248 := 0.05;
  F31F := False;
  F24C := -20; F250 := 80; F254 := -60; F258 := 40; F25C := 0.3; F260 := 4; F264 := 15; F268 := 0.1;
  F29C := [5, 6, 7];
  F2A0 := 0; F2A4 := 0; F2A8 := 0;
  F318 := -1; F31C := True; F31D := False; F320 := 0; F324 := 0;
  F328 := F24C; F32C := F250; F330 := 0;
  F334 := dep_004A89AC.dep_004A9B84; F334.F19 := False;
  F338 := 35; F33C := 2500; F340 := 0; F344 := 0.0001; F348 := 3; F34C := False;
  F350 := 45; F354 := 50; F358 := F350; F35C := F354; F360 := 0.5; F364 := False;
  F368 := 0.5; F370 := 128; F374 := 128; F36C := F374; F378 := F370; F37C := F374;
  F380 := 256; F384 := F380; F388 := F380; F38C := F384; F390 := F388;
  F394 := 256; F398 := F394; F39C := F394; F3A0 := F398; F3A4 := F39C;
  F3A8 := -1; F3AC := F20C; F3B0 := F20C; F3B4 := 0; F3B8 := 0; F3BC := False;
  F3C0 := 1; F3C4 := 1; F3C8 := 1; F3CC := 0.5; F3D0 := 0;
  dep_007A5728;
end;

end.

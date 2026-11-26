unit GB004CAD30;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TMat = record
  F0: Single; Pad0: array[0..3] of Byte; Pad1: array[0..$14-8-1] of Byte;
  F14: Single; Pad2: array[0..$28-$18-1] of Byte;
  F28: Single; Pad3: array[0..$30-$2C-1] of Byte;
  F30: TVec4;
end;
PMat = ^TMat;
TV = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: TVec4;
end;
TS = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C, F20, F24: Single;
end;
{$A1}
TX = class(TObject)
  Pad: array[0..$38-4-1] of Byte;
  F38: PMat;
  Pad2: array[0..$44-$3C-1] of Byte;
  F44: TV;
  F48: TV;
  F4C: TV;
  F50: TS;
  F54: Byte;
  Pad3: array[0..$70-$55-1] of Byte;
  F70: TV;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94; virtual; abstract;
  procedure V98; virtual; abstract;
  procedure V9C; virtual; abstract;
  procedure VA0; virtual; abstract;
  procedure VA4; virtual; abstract;
  procedure VA8; virtual; abstract;
  procedure sub_004CAD30;
end;
{$A8}
var dep_008FC98C, dep_008FBD74, dep_008FC030: ^TVec4;
procedure dep_004A229C(var V: TVec4; const A: TVec4);
implementation
procedure dep_004A229C(var V: TVec4; const A: TVec4); begin end;
procedure TX.sub_004CAD30;
begin
  FillChar(F38^, 64, 0);
  F38^.F0 := F50.F1C;
  F38^.F14 := F50.F20;
  F38^.F28 := F50.F24;
  dep_004A229C(F38^.F30, F44.F1C);
  F70.F1C := dep_008FC98C^;
  F48.F1C := dep_008FBD74^;
  F4C.F1C := dep_008FC030^;
  VA8;
  F54 := F54 and $FE;
end;
end.

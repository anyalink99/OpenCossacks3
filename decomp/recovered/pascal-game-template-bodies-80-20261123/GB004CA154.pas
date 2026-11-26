unit GB004CA154;
interface
type
TBuf = array[0..15] of Integer;
PBuf = ^TBuf;
TV = class(TObject)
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
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  class function V43: Boolean; virtual;
end;
TX = class(TObject)
  Pad0: array[0..$30-4-1] of Byte;
  F30: PBuf;
  F34: Pointer;
  F38: PBuf;
  F3C: Byte;
  Pad1: array[0..$54-$3D-1] of Byte;
  F54: Byte;
  Pad2: array[0..2] of Byte;
  F58: TX;
  procedure dep_004C9F24;
  function sub_004CA154: PBuf;
end;
function dep_00402E7C(N: Integer): Pointer;
procedure dep_004A4438(A, B, C: PBuf);
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.V11; begin end;
procedure TV.V12; begin end;
procedure TV.V13; begin end;
procedure TV.V14; begin end;
procedure TV.V15; begin end;
procedure TV.V16; begin end;
procedure TV.V17; begin end;
procedure TV.V18; begin end;
procedure TV.V19; begin end;
procedure TV.V20; begin end;
procedure TV.V21; begin end;
procedure TV.V22; begin end;
procedure TV.V23; begin end;
procedure TV.V24; begin end;
procedure TV.V25; begin end;
procedure TV.V26; begin end;
procedure TV.V27; begin end;
procedure TV.V28; begin end;
procedure TV.V29; begin end;
procedure TV.V30; begin end;
procedure TV.V31; begin end;
procedure TV.V32; begin end;
procedure TV.V33; begin end;
procedure TV.V34; begin end;
procedure TV.V35; begin end;
procedure TV.V36; begin end;
procedure TV.V37; begin end;
procedure TV.V38; begin end;
procedure TV.V39; begin end;
procedure TV.V40; begin end;
procedure TV.V41; begin end;
procedure TV.V42; begin end;
class function TV.V43: Boolean; begin end;
procedure TX.dep_004C9F24; begin end;
function dep_00402E7C(N: Integer): Pointer; begin end;
procedure dep_004A4438(A, B, C: PBuf); begin end;
function TX.sub_004CA154: PBuf;
begin
  if (F54 and 2) <> 0 then
  begin
    dep_004C9F24;
    if (F3C and $10) <> 0 then
      F30 := F58.sub_004CA154
    else
    begin
      if F30 = nil then
      begin
        F30 := dep_00402E7C($80);
        F34 := Pointer(Integer(F30) + $40);
      end;
      if (F58 <> nil) and not TV(F58).V43 then
        dep_004A4438(F38, F58.sub_004CA154, F30)
      else
        F30^ := F38^;
    end;
    F54 := F54 and $FD;
    F54 := F54 or 4;
  end;
  Result := F30;
end;
end.

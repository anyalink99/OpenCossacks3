//sym TV007A5728.sub_007A5728
unit GB007A5728;
interface
type
TVec = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TW = class(TObject)
  procedure dep_00890910(const V: TVec4);
  procedure dep_00890CD0(const V: TVec4);
end;
TB = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW;
end;
TV007A5728 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW;
  F48: TW;
  F4C: TW;
  Pad1: array[0..99] of Byte;
  FB4: TB;
  Pad2: array[0..263] of Byte;
  F1C0, F1C4: Single;
  Pad3: array[0..35] of Byte;
  F1EC: Boolean;
  Pad4: array[0..274] of Byte;
  F300: TVec;
  F30C: TVec;
  Pad5: array[0..5] of Byte;
  F31E: Boolean;
  procedure dep_004CE9E4(B: Boolean);
  procedure dep_004CE9F4(F: Single);
  procedure dep_004CEA30(F: Single);
  procedure dep_004CE8BC(F: Single);
  procedure dep_004CE890(F: Single);
  procedure dep_007A58B4;
  procedure dep_007A8DE8(B: Boolean);
  procedure dep_007A8C0C(B: Boolean);
  procedure sub_007A5728;
end;
function dep_004A2224(X, Y, Z: Single): TVec4;
function dep_004A2144(X, Y, Z: Single): TVec;
implementation
procedure TW.dep_00890910(const V: TVec4); begin end;
procedure TW.dep_00890CD0(const V: TVec4); begin end;
procedure TV007A5728.dep_004CE9E4(B: Boolean); begin end;
procedure TV007A5728.dep_004CE9F4(F: Single); begin end;
procedure TV007A5728.dep_004CEA30(F: Single); begin end;
procedure TV007A5728.dep_004CE8BC(F: Single); begin end;
procedure TV007A5728.dep_004CE890(F: Single); begin end;
procedure TV007A5728.dep_007A58B4; begin end;
procedure TV007A5728.dep_007A8DE8(B: Boolean); begin end;
procedure TV007A5728.dep_007A8C0C(B: Boolean); begin end;
function dep_004A2224(X, Y, Z: Single): TVec4; begin Result.X := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec; begin Result.X := 0; end;
procedure TV007A5728.sub_007A5728;
var P: TB;
begin
  F48.dep_00890910(dep_004A2224(0, 0, -1));
  F4C.dep_00890910(dep_004A2224(0, 1, 0));
  dep_004CE9E4(False);
  dep_004CE9F4(2);
  dep_004CEA30(2);
  F44.dep_00890CD0(dep_004A2224(0, 12, 6));
  F300 := dep_004A2144(0, 12, 6);
  dep_004CE8BC(50);
  dep_004CE890(50);
  F1C0 := 1;
  F1C4 := 1;
  P := FB4;
  if P <> nil then begin
    P.F44.dep_00890CD0(dep_004A2224(0, 0, 0));
    F30C := dep_004A2144(0, 0, 0);
  end;
  F1EC := True;
  dep_007A58B4;
  dep_007A8DE8(False);
  dep_007A8C0C(False);
  F31E := True;
end;
end.

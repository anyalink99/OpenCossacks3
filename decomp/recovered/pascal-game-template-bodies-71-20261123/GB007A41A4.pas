//sym TV007A41A4.sub_007A41A4
unit GB007A41A4;
interface
type
TVec = record X, Y, Z: Single; end;
TPr = record A, B: Integer; end;
TW38 = class(TObject)
  function dep_00890D28: TVec;
end;
TO14 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TPr;
  F38: Byte;
  procedure dep_007C255C(B: Byte);
  procedure dep_007C2544(I: Integer);
  procedure dep_007C0540;
end;
TOb = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TO14;
  Pad1: array[0..23] of Byte;
  F30: Byte;
  Pad2: array[0..134] of Byte;
  FB8, FB9, FBA, FBB, FBC, FBD: Byte;
  Pad3: array[0..1] of Byte;
  FC0: Integer;
  Pad4: array[0..31] of Byte;
  FE4, FE8, FEC, FF0, FF4, FF8, FFC, F100: Integer;
  Pad5: Integer;
  F108: Integer;
  procedure dep_007B1F64(A, B: Integer; const V: TVec);
  procedure dep_007BDE58(F: Single);
  procedure dep_007BDE80(F: Single);
  procedure dep_007BDEA8(F: Single);
  procedure dep_007BDED0(F: Single);
  procedure dep_007BDEF8(B: Byte);
  procedure dep_007BDF18(F: Single);
  procedure dep_007BFD1C(F: Single);
  procedure dep_007B0508;
end;
TV007A41A4 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  Pad1: Integer;
  F28: Byte;
  Pad2: array[0..14] of Byte;
  F38: TW38;
  F3C, F40, F44, F48, F4C: Single;
  F50: Byte;
  Pad3: array[0..2] of Byte;
  F54: Single;
  F58, F59, F5A, F5B, F5C, F5D: Byte;
  Pad4: array[0..1] of Byte;
  F60: Integer;
  F64: Integer;
  F68, F69: Byte;
  Pad5: array[0..1] of Byte;
  F6C: TPr;
  F74, F78, F7C, F80, F84, F88, F8C, F90, F94: Integer;
  function dep_007A2DD0: TOb;
  function dep_007A2E14: Integer;
  procedure dep_007A29C4;
  procedure sub_007A41A4;
end;
implementation
function TW38.dep_00890D28: TVec; begin Result.X := 0; end;
procedure TO14.dep_007C255C(B: Byte); begin end;
procedure TO14.dep_007C2544(I: Integer); begin end;
procedure TO14.dep_007C0540; begin end;
procedure TOb.dep_007B1F64(A, B: Integer; const V: TVec); begin end;
procedure TOb.dep_007BDE58(F: Single); begin end;
procedure TOb.dep_007BDE80(F: Single); begin end;
procedure TOb.dep_007BDEA8(F: Single); begin end;
procedure TOb.dep_007BDED0(F: Single); begin end;
procedure TOb.dep_007BDEF8(B: Byte); begin end;
procedure TOb.dep_007BDF18(F: Single); begin end;
procedure TOb.dep_007BFD1C(F: Single); begin end;
procedure TOb.dep_007B0508; begin end;
function TV007A41A4.dep_007A2DD0: TOb; begin Result := nil; end;
function TV007A41A4.dep_007A2E14: Integer; begin Result := 0; end;
procedure TV007A41A4.dep_007A29C4; begin end;
procedure TV007A41A4.sub_007A41A4;
var V: TVec; O: TOb;
begin
  O := dep_007A2DD0;
  if O <> nil then begin
    V := F38.dep_00890D28;
    O.dep_007B1F64(F20, dep_007A2E14, V);
    O.F30 := F28;
    O.dep_007BDE58(F40);
    O.dep_007BDE80(F44);
    O.dep_007BDEA8(F48);
    O.dep_007BDED0(F4C);
    O.dep_007BDEF8(F50);
    O.dep_007BDF18(F54);
    O.FB8 := F58;
    O.FB9 := F59;
    O.FBC := F5B;
    O.FBB := F5C;
    O.FBD := F5D;
    with O.F14 do begin
      F38 := Self.F68;
      dep_007C255C(Self.F69);
    end;
    with O.F14 do begin
      F30 := Self.F6C;
      dep_007C2544(Self.F64);
    end;
    O.dep_007BFD1C(F3C);
    O.FBA := F5A;
    O.FC0 := F60;
    O.FE4 := F74; O.FE8 := F78; O.FEC := F7C; O.FF0 := F80; O.FF4 := F84; O.FF8 := F88; O.FFC := F8C;
    O.F100 := F90;
    O.F108 := F94;
    O.F14.dep_007C0540;
    O.dep_007B0508;
  end;
  dep_007A29C4;
end;
end.

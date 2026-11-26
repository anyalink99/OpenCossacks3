unit GB00889E24;
//META {"keep_classes": ["TC00887D14"]}
interface
type
TVec3 = record X, Y, Z: Single; end;
TR = record A: array[0..3] of Integer; end;
TA = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TR;
  procedure dep_00890CD0(const R: TR);
end;
TB = class(TObject)
  procedure dep_00890D28(var V: TVec3);
  procedure dep_00890D00(const V: TVec3);
end;
TC00887D14 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  F18: TA;
  F1C, F20: TB;
  F24, F28, F2C: Integer;
  F30, F31, F32, F33, F34: Boolean;
  Pad1: array[0..$40-$35-1] of Byte;
  F40, F44: Integer;
  F48: Boolean;
  Pad2: array[0..2] of Byte;
  F4C, F50, F54, F58: Integer;
  procedure sub_00889E24(Source: TObject);
end;
implementation
procedure TA.dep_00890CD0(const R: TR); begin end;
procedure TB.dep_00890D28(var V: TVec3); begin end;
procedure TB.dep_00890D00(const V: TVec3); begin end;
procedure TC00887D14.sub_00889E24(Source: TObject);
var V: TVec3;
begin
  if Source is TC00887D14 then begin
    F18.dep_00890CD0(TC00887D14(Source).F18.F1C);
    TC00887D14(Source).F1C.dep_00890D28(V);
    F1C.dep_00890D00(V);
    TC00887D14(Source).F20.dep_00890D28(V);
    F20.dep_00890D00(V);
    F24 := TC00887D14(Source).F24;
    F28 := TC00887D14(Source).F28;
    F2C := TC00887D14(Source).F2C;
    F30 := TC00887D14(Source).F30;
    F40 := TC00887D14(Source).F40;
    F31 := TC00887D14(Source).F31;
    F32 := TC00887D14(Source).F32;
    F33 := TC00887D14(Source).F33;
    F34 := TC00887D14(Source).F34;
    F14 := TC00887D14(Source).F14;
    F44 := TC00887D14(Source).F44;
    F48 := TC00887D14(Source).F48;
    F4C := TC00887D14(Source).F4C;
    F50 := TC00887D14(Source).F50;
    F54 := TC00887D14(Source).F54;
    F58 := TC00887D14(Source).F58;
  end;
end;
end.

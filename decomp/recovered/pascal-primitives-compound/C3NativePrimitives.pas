unit C3NativePrimitives;
interface
type
  C3PU8 = ^Byte;
  C3PU16 = ^Word;
  C3PU32 = ^Cardinal;
  C3Field32_0000 = packed record
    Value: Cardinal;
  end;
  PC3Field32_0000 = ^C3Field32_0000;
  C3Field32_0004 = packed record
    Padding: array[0..3] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0004 = ^C3Field32_0004;
  C3Field32_0008 = packed record
    Padding: array[0..7] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0008 = ^C3Field32_0008;
  C3Field32_000C = packed record
    Padding: array[0..11] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_000C = ^C3Field32_000C;
  C3Field32_0010 = packed record
    Padding: array[0..15] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0010 = ^C3Field32_0010;
  C3Field32_0014 = packed record
    Padding: array[0..19] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0014 = ^C3Field32_0014;
  C3Field32_0018 = packed record
    Padding: array[0..23] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0018 = ^C3Field32_0018;
  C3Field32_001C = packed record
    Padding: array[0..27] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_001C = ^C3Field32_001C;
  C3Field32_0020 = packed record
    Padding: array[0..31] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0020 = ^C3Field32_0020;
  C3Field32_0024 = packed record
    Padding: array[0..35] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0024 = ^C3Field32_0024;
  C3Field32_0028 = packed record
    Padding: array[0..39] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0028 = ^C3Field32_0028;
  C3Field32_002C = packed record
    Padding: array[0..43] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_002C = ^C3Field32_002C;
  C3Field32_0030 = packed record
    Padding: array[0..47] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0030 = ^C3Field32_0030;
  C3Field32_0034 = packed record
    Padding: array[0..51] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0034 = ^C3Field32_0034;
  C3Field32_0038 = packed record
    Padding: array[0..55] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0038 = ^C3Field32_0038;
  C3Field32_003C = packed record
    Padding: array[0..59] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_003C = ^C3Field32_003C;
  C3Field32_0040 = packed record
    Padding: array[0..63] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0040 = ^C3Field32_0040;
  C3Field32_0044 = packed record
    Padding: array[0..67] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0044 = ^C3Field32_0044;
  C3Field32_004C = packed record
    Padding: array[0..75] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_004C = ^C3Field32_004C;
  C3Field32_0050 = packed record
    Padding: array[0..79] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0050 = ^C3Field32_0050;
  C3Field32_0058 = packed record
    Padding: array[0..87] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0058 = ^C3Field32_0058;
  C3Field32_005C = packed record
    Padding: array[0..91] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_005C = ^C3Field32_005C;
  C3Field32_0060 = packed record
    Padding: array[0..95] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0060 = ^C3Field32_0060;
  C3Field32_0068 = packed record
    Padding: array[0..103] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0068 = ^C3Field32_0068;
  C3Field32_0088 = packed record
    Padding: array[0..135] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0088 = ^C3Field32_0088;
  C3Field32_0090 = packed record
    Padding: array[0..143] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0090 = ^C3Field32_0090;
  C3Field32_0094 = packed record
    Padding: array[0..147] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0094 = ^C3Field32_0094;
  C3Field32_00A0 = packed record
    Padding: array[0..159] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00A0 = ^C3Field32_00A0;
  C3Field32_00A4 = packed record
    Padding: array[0..163] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00A4 = ^C3Field32_00A4;
  C3Field32_00A8 = packed record
    Padding: array[0..167] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00A8 = ^C3Field32_00A8;
  C3Field32_00AC = packed record
    Padding: array[0..171] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00AC = ^C3Field32_00AC;
  C3Field32_00B0 = packed record
    Padding: array[0..175] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00B0 = ^C3Field32_00B0;
  C3Field32_00B4 = packed record
    Padding: array[0..179] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00B4 = ^C3Field32_00B4;
  C3Field32_00B8 = packed record
    Padding: array[0..183] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00B8 = ^C3Field32_00B8;
  C3Field32_00BC = packed record
    Padding: array[0..187] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00BC = ^C3Field32_00BC;
  C3Field32_00C8 = packed record
    Padding: array[0..199] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00C8 = ^C3Field32_00C8;
  C3Field32_00CC = packed record
    Padding: array[0..203] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00CC = ^C3Field32_00CC;
  C3Field32_00D0 = packed record
    Padding: array[0..207] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00D0 = ^C3Field32_00D0;
  C3Field32_00D4 = packed record
    Padding: array[0..211] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00D4 = ^C3Field32_00D4;
  C3Field32_00E4 = packed record
    Padding: array[0..227] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00E4 = ^C3Field32_00E4;
  C3Field32_00F0 = packed record
    Padding: array[0..239] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00F0 = ^C3Field32_00F0;
  C3Field32_00F4 = packed record
    Padding: array[0..243] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00F4 = ^C3Field32_00F4;
  C3Field32_0100 = packed record
    Padding: array[0..255] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0100 = ^C3Field32_0100;
  C3Field32_010C = packed record
    Padding: array[0..267] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_010C = ^C3Field32_010C;
  C3Field32_0110 = packed record
    Padding: array[0..271] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0110 = ^C3Field32_0110;
  C3Field32_0118 = packed record
    Padding: array[0..279] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0118 = ^C3Field32_0118;
  C3Field32_0120 = packed record
    Padding: array[0..287] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0120 = ^C3Field32_0120;
  C3Field32_0134 = packed record
    Padding: array[0..307] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0134 = ^C3Field32_0134;
  C3Field32_0138 = packed record
    Padding: array[0..311] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0138 = ^C3Field32_0138;
  C3Field32_013C = packed record
    Padding: array[0..315] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_013C = ^C3Field32_013C;
  C3Field32_0140 = packed record
    Padding: array[0..319] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0140 = ^C3Field32_0140;
  C3Field32_0174 = packed record
    Padding: array[0..371] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0174 = ^C3Field32_0174;
  C3Field32_017C = packed record
    Padding: array[0..379] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_017C = ^C3Field32_017C;
  C3Field32_0180 = packed record
    Padding: array[0..383] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0180 = ^C3Field32_0180;
  C3Field32_01AC = packed record
    Padding: array[0..427] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_01AC = ^C3Field32_01AC;
  C3Field32_0208 = packed record
    Padding: array[0..519] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0208 = ^C3Field32_0208;
  C3Field32_0210 = packed record
    Padding: array[0..527] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0210 = ^C3Field32_0210;
  C3Field32_0220 = packed record
    Padding: array[0..543] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0220 = ^C3Field32_0220;
  C3Field32_0290 = packed record
    Padding: array[0..655] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0290 = ^C3Field32_0290;
  C3Field32_02B0 = packed record
    Padding: array[0..687] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_02B0 = ^C3Field32_02B0;
  C3Field32_039C = packed record
    Padding: array[0..923] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_039C = ^C3Field32_039C;
  C3Field32_065C = packed record
    Padding: array[0..1627] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_065C = ^C3Field32_065C;
  C3Field8_0000 = packed record
    Value: Byte;
  end;
  PC3Field8_0000 = ^C3Field8_0000;
  C3Field8_0001 = packed record
    Padding: array[0..0] of Byte;
    Value: Byte;
  end;
  PC3Field8_0001 = ^C3Field8_0001;
  C3Field8_0002 = packed record
    Padding: array[0..1] of Byte;
    Value: Byte;
  end;
  PC3Field8_0002 = ^C3Field8_0002;
  C3Field8_0003 = packed record
    Padding: array[0..2] of Byte;
    Value: Byte;
  end;
  PC3Field8_0003 = ^C3Field8_0003;
  C3Field8_0008 = packed record
    Padding: array[0..7] of Byte;
    Value: Byte;
  end;
  PC3Field8_0008 = ^C3Field8_0008;
  C3Field8_0009 = packed record
    Padding: array[0..8] of Byte;
    Value: Byte;
  end;
  PC3Field8_0009 = ^C3Field8_0009;
  C3Field8_000C = packed record
    Padding: array[0..11] of Byte;
    Value: Byte;
  end;
  PC3Field8_000C = ^C3Field8_000C;
  C3Field8_0010 = packed record
    Padding: array[0..15] of Byte;
    Value: Byte;
  end;
  PC3Field8_0010 = ^C3Field8_0010;
  C3Field8_0018 = packed record
    Padding: array[0..23] of Byte;
    Value: Byte;
  end;
  PC3Field8_0018 = ^C3Field8_0018;
  C3Field8_0020 = packed record
    Padding: array[0..31] of Byte;
    Value: Byte;
  end;
  PC3Field8_0020 = ^C3Field8_0020;
  C3Field8_0040 = packed record
    Padding: array[0..63] of Byte;
    Value: Byte;
  end;
  PC3Field8_0040 = ^C3Field8_0040;
  C3Field8_0048 = packed record
    Padding: array[0..71] of Byte;
    Value: Byte;
  end;
  PC3Field8_0048 = ^C3Field8_0048;
  C3Field8_0054 = packed record
    Padding: array[0..83] of Byte;
    Value: Byte;
  end;
  PC3Field8_0054 = ^C3Field8_0054;
  C3Field8_0055 = packed record
    Padding: array[0..84] of Byte;
    Value: Byte;
  end;
  PC3Field8_0055 = ^C3Field8_0055;
  C3Field8_0056 = packed record
    Padding: array[0..85] of Byte;
    Value: Byte;
  end;
  PC3Field8_0056 = ^C3Field8_0056;
  C3Field8_0057 = packed record
    Padding: array[0..86] of Byte;
    Value: Byte;
  end;
  PC3Field8_0057 = ^C3Field8_0057;
  C3Field8_0058 = packed record
    Padding: array[0..87] of Byte;
    Value: Byte;
  end;
  PC3Field8_0058 = ^C3Field8_0058;
  C3Field8_005B = packed record
    Padding: array[0..90] of Byte;
    Value: Byte;
  end;
  PC3Field8_005B = ^C3Field8_005B;
  C3Field8_0064 = packed record
    Padding: array[0..99] of Byte;
    Value: Byte;
  end;
  PC3Field8_0064 = ^C3Field8_0064;
  C3Field8_0069 = packed record
    Padding: array[0..104] of Byte;
    Value: Byte;
  end;
  PC3Field8_0069 = ^C3Field8_0069;
  C3Field8_0074 = packed record
    Padding: array[0..115] of Byte;
    Value: Byte;
  end;
  PC3Field8_0074 = ^C3Field8_0074;
  C3Field8_008C = packed record
    Padding: array[0..139] of Byte;
    Value: Byte;
  end;
  PC3Field8_008C = ^C3Field8_008C;
  C3Field8_008D = packed record
    Padding: array[0..140] of Byte;
    Value: Byte;
  end;
  PC3Field8_008D = ^C3Field8_008D;
  C3Field8_0094 = packed record
    Padding: array[0..147] of Byte;
    Value: Byte;
  end;
  PC3Field8_0094 = ^C3Field8_0094;
  C3Field8_0095 = packed record
    Padding: array[0..148] of Byte;
    Value: Byte;
  end;
  PC3Field8_0095 = ^C3Field8_0095;
  C3Field8_009C = packed record
    Padding: array[0..155] of Byte;
    Value: Byte;
  end;
  PC3Field8_009C = ^C3Field8_009C;
  C3Field8_009D = packed record
    Padding: array[0..156] of Byte;
    Value: Byte;
  end;
  PC3Field8_009D = ^C3Field8_009D;
  C3Field8_00A4 = packed record
    Padding: array[0..163] of Byte;
    Value: Byte;
  end;
  PC3Field8_00A4 = ^C3Field8_00A4;
  C3Field8_00A5 = packed record
    Padding: array[0..164] of Byte;
    Value: Byte;
  end;
  PC3Field8_00A5 = ^C3Field8_00A5;
  C3Field8_00AC = packed record
    Padding: array[0..171] of Byte;
    Value: Byte;
  end;
  PC3Field8_00AC = ^C3Field8_00AC;
  C3Field8_00AD = packed record
    Padding: array[0..172] of Byte;
    Value: Byte;
  end;
  PC3Field8_00AD = ^C3Field8_00AD;
  C3Field8_00AE = packed record
    Padding: array[0..173] of Byte;
    Value: Byte;
  end;
  PC3Field8_00AE = ^C3Field8_00AE;
  C3Field8_00B4 = packed record
    Padding: array[0..179] of Byte;
    Value: Byte;
  end;
  PC3Field8_00B4 = ^C3Field8_00B4;
  C3Field8_00B5 = packed record
    Padding: array[0..180] of Byte;
    Value: Byte;
  end;
  PC3Field8_00B5 = ^C3Field8_00B5;
  C3Field8_00BC = packed record
    Padding: array[0..187] of Byte;
    Value: Byte;
  end;
  PC3Field8_00BC = ^C3Field8_00BC;
  C3Field8_00BD = packed record
    Padding: array[0..188] of Byte;
    Value: Byte;
  end;
  PC3Field8_00BD = ^C3Field8_00BD;
  C3Field8_00C8 = packed record
    Padding: array[0..199] of Byte;
    Value: Byte;
  end;
  PC3Field8_00C8 = ^C3Field8_00C8;
  C3Field8_00D0 = packed record
    Padding: array[0..207] of Byte;
    Value: Byte;
  end;
  PC3Field8_00D0 = ^C3Field8_00D0;
  C3Field8_00D2 = packed record
    Padding: array[0..209] of Byte;
    Value: Byte;
  end;
  PC3Field8_00D2 = ^C3Field8_00D2;
  C3Field8_00E0 = packed record
    Padding: array[0..223] of Byte;
    Value: Byte;
  end;
  PC3Field8_00E0 = ^C3Field8_00E0;
  C3Field8_00FA = packed record
    Padding: array[0..249] of Byte;
    Value: Byte;
  end;
  PC3Field8_00FA = ^C3Field8_00FA;
  C3Field8_0370 = packed record
    Padding: array[0..879] of Byte;
    Value: Byte;
  end;
  PC3Field8_0370 = ^C3Field8_0370;
  C3Field8_0E8C = packed record
    Padding: array[0..3723] of Byte;
    Value: Byte;
  end;
  PC3Field8_0E8C = ^C3Field8_0E8C;
procedure sub_00742054(A: Pointer);
function sub_00777A30(A: Pointer): Cardinal;
procedure sub_005D1EE8(A: Pointer);
procedure sub_0051B4CC(A: Pointer);
function sub_00568C70(A: Pointer): Cardinal;
function sub_0078D858(A: Pointer): Byte;
function sub_007CE4FC(A: Pointer): Byte;
function sub_007D0298(A: Pointer): Byte;
function sub_007D02EC(A: Pointer): Byte;
function sub_007D030C(A: Pointer): Byte;
function sub_007D0360(A: Pointer): Byte;
function sub_007D0380(A: Pointer): Byte;
function sub_007D03D4(A: Pointer): Byte;
function sub_007D03F4(A: Pointer): Byte;
function sub_007D0448(A: Pointer): Byte;
function sub_007D0468(A: Pointer): Byte;
function sub_007D0488(A: Pointer): Byte;
function sub_007D04DC(A: Pointer): Byte;
function sub_007D04FC(A: Pointer): Byte;
function sub_007D0550(A: Pointer): Byte;
function sub_00579FAC(A: Pointer): Cardinal;
function sub_0057A2B4(A: Pointer): Cardinal;
function sub_007101F8(A: Pointer): Cardinal;
function sub_00710228(A: Pointer): Cardinal;
function sub_00710238(A: Pointer): Cardinal;
function sub_00710248(A: Pointer): Cardinal;
function sub_00710270(A: Pointer): Cardinal;
function sub_00710294(A: Pointer): Cardinal;
function sub_007174B4(A: Pointer): Cardinal;
function sub_007175C0(A: Pointer): Byte;
function sub_0074E640(A: Pointer): Byte;
function sub_0074E660(A: Pointer): Byte;
function sub_00777A20(A: Pointer): Cardinal;
function sub_007C3328(A: Pointer): Byte;
function sub_007C3384(A: Pointer): Cardinal;
function sub_007C749C(A: Pointer): Cardinal;
function sub_007C76A8(A: Pointer): Cardinal;
function sub_007C76EC(A: Pointer): Cardinal;
function sub_007C770C(A: Pointer): Cardinal;
function sub_007C772C(A: Pointer): Cardinal;
function sub_007C774C(A: Pointer): Cardinal;
function sub_007C7784(A: Pointer): Byte;
function sub_007C7AA0(A: Pointer): Cardinal;
function sub_007C7CD4(A: Pointer): Cardinal;
function sub_0081B914(A: Pointer): Cardinal;
function sub_0081B930(A: Pointer): Cardinal;
procedure sub_0052137C(A: Pointer);
procedure sub_0052D7C4(A: Pointer);
function sub_004D2B90(A: Pointer): Cardinal;
function sub_004EAF48(A: Pointer): Cardinal;
function sub_004EAF54(A: Pointer): Cardinal;
function sub_0057C5F4(A: Pointer): Cardinal;
function sub_0057C650(A: Pointer): Byte;
function sub_005AD474(A: Pointer): Byte;
function sub_005AD500(A: Pointer): Byte;
function sub_005AD578(A: Pointer): Cardinal;
function sub_005B2D44(A: Pointer): Cardinal;
function sub_005DB29C(A: Pointer): Byte;
function sub_005F616C(A: Pointer): Cardinal;
function sub_0073EA14(A: Pointer): Cardinal;
function sub_00743E60(A: Pointer): Cardinal;
function sub_0074E5F4(A: Pointer): Byte;
function sub_0074E60C(A: Pointer): Byte;
function sub_0074E624(A: Pointer): Byte;
function sub_0074E670(A: Pointer): Cardinal;
function sub_007710B4(A: Pointer): Cardinal;
function sub_007745D0(A: Pointer): Cardinal;
function sub_0078E2EC(A: Pointer): Byte;
function sub_0078F8BC(A: Pointer): Cardinal;
function sub_0078F8C8(A: Pointer): Cardinal;
function sub_007B5190(A: Pointer): Cardinal;
function sub_007B5424(A: Pointer): Cardinal;
function sub_007BDF54(A: Pointer): Cardinal;
function sub_0081872C(A: Pointer): Cardinal;
function sub_0086C8C4(A: Pointer): Cardinal;
function sub_008890E4(A: Pointer): Cardinal;
function sub_008B5274(A: Pointer): Cardinal;
function sub_008C071C(A: Pointer): Cardinal;
procedure sub_0051B298(A: Pointer);
procedure sub_0070EA28(A: Pointer);
procedure sub_008127D8(A: Pointer);
procedure sub_008BF7BC(A: Pointer);
procedure sub_008EB1E8(A: Pointer);
function sub_004C60B8(A: Pointer): Cardinal;
function sub_004EEC64(A: Pointer): Cardinal;
function sub_004F56B0(A: Pointer): Cardinal;
function sub_004FB930(A: Pointer): Cardinal;
function sub_0051944C(A: Pointer): Cardinal;
function sub_0051CC94(A: Pointer): Cardinal;
function sub_0051F980(A: Pointer): Cardinal;
function sub_00520078(A: Pointer): Cardinal;
function sub_005200B4(A: Pointer): Cardinal;
function sub_005200F0(A: Pointer): Cardinal;
function sub_0052012C(A: Pointer): Cardinal;
function sub_00520F94(A: Pointer): Cardinal;
function sub_005221D4(A: Pointer): Cardinal;
function sub_005225CC(A: Pointer): Cardinal;
function sub_0052E9EC(A: Pointer): Cardinal;
function sub_0053C20C(A: Pointer): Cardinal;
function sub_0053E550(A: Pointer): Cardinal;
function sub_00546B4C(A: Pointer): Cardinal;
function sub_0056174C(A: Pointer): Cardinal;
function sub_00562434(A: Pointer): Cardinal;
function sub_00567AF8(A: Pointer): Cardinal;
function sub_00567B00(A: Pointer): Cardinal;
function sub_0056A934(A: Pointer): Cardinal;
function sub_00572B6C(A: Pointer): Cardinal;
function sub_00572B78(A: Pointer): Cardinal;
function sub_00573BE4(A: Pointer): Cardinal;
function sub_00574A00(A: Pointer): Cardinal;
function sub_0057611C(A: Pointer): Cardinal;
function sub_00576250(A: Pointer): Cardinal;
function sub_0057CE58(A: Pointer): Cardinal;
function sub_0057CE6C(A: Pointer): Cardinal;
function sub_0057CE80(A: Pointer): Byte;
function sub_00585A24(A: Pointer): Cardinal;
function sub_00596ED4(A: Pointer): Cardinal;
function sub_00599B04(A: Pointer): Cardinal;
function sub_005AC674(A: Pointer): Cardinal;
function sub_005B362C(A: Pointer): Cardinal;
function sub_005B36B4(A: Pointer): Cardinal;
function sub_005B395C(A: Pointer): Cardinal;
function sub_005BAAA8(A: Pointer): Cardinal;
function sub_005BAB34(A: Pointer): Cardinal;
function sub_005BB308(A: Pointer): Cardinal;
function sub_005DE0BC(A: Pointer): Cardinal;
function sub_005DF6C8(A: Pointer): Cardinal;
function sub_005E19B0(A: Pointer): Cardinal;
function sub_005E26E8(A: Pointer): Cardinal;
function sub_005EFDBC(A: Pointer): Cardinal;
function sub_00614ED0(A: Pointer): Cardinal;
function sub_00617E80(A: Pointer): Cardinal;
function sub_00622824(A: Pointer): Cardinal;
function sub_006256EC(A: Pointer): Cardinal;
function sub_00629F00(A: Pointer): Cardinal;
function sub_0062B77C(A: Pointer): Cardinal;
function sub_006D2B5C(A: Pointer): Cardinal;
function sub_006D67DC(A: Pointer): Cardinal;
function sub_00710068(A: Pointer): Cardinal;
function sub_007101F0(A: Pointer): Cardinal;
function sub_00710208(A: Pointer): Cardinal;
function sub_00710210(A: Pointer): Cardinal;
function sub_00710220(A: Pointer): Cardinal;
function sub_00710258(A: Pointer): Cardinal;
function sub_00710260(A: Pointer): Cardinal;
function sub_00710268(A: Pointer): Cardinal;
function sub_007102A4(A: Pointer): Cardinal;
function sub_00739C20(A: Pointer): Cardinal;
function sub_0073B8DC(A: Pointer): Cardinal;
function sub_0075380C(A: Pointer): Cardinal;
function sub_0075C370(A: Pointer): Cardinal;
function sub_0075C378(A: Pointer): Cardinal;
function sub_0075C380(A: Pointer): Cardinal;
function sub_0075D1C8(A: Pointer): Cardinal;
function sub_0075E0F4(A: Pointer): Cardinal;
function sub_0075F938(A: Pointer): Cardinal;
function sub_0075F960(A: Pointer): Cardinal;
function sub_0075F988(A: Pointer): Cardinal;
function sub_0075F9B0(A: Pointer): Cardinal;
function sub_0075F9D8(A: Pointer): Cardinal;
function sub_0075FA00(A: Pointer): Cardinal;
function sub_0075FA28(A: Pointer): Cardinal;
function sub_0075FA50(A: Pointer): Cardinal;
function sub_0075FA78(A: Pointer): Cardinal;
function sub_00767FF0(A: Pointer): Cardinal;
function sub_007680CC(A: Pointer): Cardinal;
function sub_0078A374(A: Pointer): Cardinal;
function sub_0078DBD4(A: Pointer): Cardinal;
function sub_0078DEF8(A: Pointer): Cardinal;
function sub_0078E100(A: Pointer): Cardinal;
function sub_0078E460(A: Pointer): Byte;
function sub_0078E468(A: Pointer): Cardinal;
function sub_0078EB70(A: Pointer): Cardinal;
function sub_0078EBD0(A: Pointer): Cardinal;
function sub_0078FFF4(A: Pointer): Cardinal;
function sub_0079AF6C(A: Pointer): Cardinal;
function sub_007A4B0C(A: Pointer): Cardinal;
function sub_007A4E88(A: Pointer): Cardinal;
function sub_007B049C(A: Pointer): Cardinal;
function sub_007B1F4C(A: Pointer): Cardinal;
function sub_007D1E20(A: Pointer): Cardinal;
function sub_007E6E84(A: Pointer): Cardinal;
function sub_0080CA14(A: Pointer): Cardinal;
function sub_0081881C(A: Pointer): Cardinal;
function sub_0081FBC4(A: Pointer): Cardinal;
function sub_0082E3DC(A: Pointer): Cardinal;
function sub_008364A4(A: Pointer): Cardinal;
function sub_0083F088(A: Pointer): Cardinal;
function sub_00843E5C(A: Pointer): Cardinal;
function sub_008442B0(A: Pointer): Cardinal;
function sub_0084E098(A: Pointer): Cardinal;
function sub_008534C4(A: Pointer): Cardinal;
function sub_00859110(A: Pointer): Cardinal;
function sub_00859E74(A: Pointer): Cardinal;
function sub_0085A864(A: Pointer): Cardinal;
function sub_0086122C(A: Pointer): Cardinal;
function sub_00863B54(A: Pointer): Cardinal;
function sub_0086E5E4(A: Pointer): Cardinal;
function sub_008700B0(A: Pointer): Cardinal;
function sub_00872228(A: Pointer): Cardinal;
function sub_008726CC(A: Pointer): Cardinal;
function sub_00883194(A: Pointer): Cardinal;
function sub_008831C0(A: Pointer): Cardinal;
function sub_00888F00(A: Pointer): Cardinal;
function sub_0089339C(A: Pointer): Cardinal;
function sub_008959B0(A: Pointer): Cardinal;
function sub_0089909C(A: Pointer): Cardinal;
function sub_0089CDD8(A: Pointer): Cardinal;
function sub_008A0C30(A: Pointer): Cardinal;
function sub_008A0C38(A: Pointer): Cardinal;
function sub_008A0C40(A: Pointer): Cardinal;
function sub_008A0C54(A: Pointer): Byte;
function sub_008A6BE8(A: Pointer): Cardinal;
function sub_008D1368(A: Pointer): Cardinal;
function sub_0089DED4(A: Pointer): Cardinal;
procedure sub_0054171C(A: Pointer);
procedure sub_0076A31C(A: Pointer);
procedure sub_0076A630(A: Pointer);
procedure sub_0076A99C(A: Pointer);
procedure sub_007A4A6C(A: Pointer);
procedure sub_007A4A88(A: Pointer);
procedure sub_008BFCB8(A: Pointer);
procedure sub_008D1D08(A: Pointer);
procedure sub_008D1D10(A: Pointer);
procedure sub_008D1D18(A: Pointer);
implementation
// @native VA=$00742054; pattern=constant_field_set; not an original name/prototype
procedure sub_00742054(A: Pointer);
begin
  PC3Field32_010C(A)^.Value := $3F800000;
  PC3Field32_0110(A)^.Value := $3F000000;
end;

// @native VA=$00777A30; pattern=field_chain; not an original name/prototype
function sub_00777A30(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00CC(Pointer(PC3Field32_00B4(Pointer(PC3Field32_0100(A)^.Value))^.Value))^.Value;
end;

// @native VA=$005D1EE8; pattern=constant_field_set; not an original name/prototype
procedure sub_005D1EE8(A: Pointer);
begin
  PC3Field8_0055(A)^.Value := $1;
  PC3Field8_0056(A)^.Value := $1;
  PC3Field8_0057(A)^.Value := $1;
  PC3Field8_0054(A)^.Value := $1;
end;

// @native VA=$0051B4CC; pattern=constant_field_set; not an original name/prototype
procedure sub_0051B4CC(A: Pointer);
begin
  PC3Field8_0000(A)^.Value := $0;
  PC3Field8_0001(A)^.Value := $0;
  PC3Field8_0002(A)^.Value := $0;
  PC3Field8_0003(A)^.Value := $0;
end;

// @native VA=$00568C70; pattern=field_chain; not an original name/prototype
function sub_00568C70(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0038(Pointer(PC3Field32_00A0(Pointer(PC3Field32_00A0(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0078D858; pattern=field_chain; not an original name/prototype
function sub_0078D858(A: Pointer): Byte;
begin
  Result := PC3Field8_00AC(Pointer(PC3Field32_0004(Pointer(PC3Field32_0004(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value))^.Value;
end;

// @native VA=$007CE4FC; pattern=field_chain; not an original name/prototype
function sub_007CE4FC(A: Pointer): Byte;
begin
  Result := PC3Field8_00BD(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0298; pattern=field_chain; not an original name/prototype
function sub_007D0298(A: Pointer): Byte;
begin
  Result := PC3Field8_008C(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D02EC; pattern=field_chain; not an original name/prototype
function sub_007D02EC(A: Pointer): Byte;
begin
  Result := PC3Field8_0094(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D030C; pattern=field_chain; not an original name/prototype
function sub_007D030C(A: Pointer): Byte;
begin
  Result := PC3Field8_0095(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0360; pattern=field_chain; not an original name/prototype
function sub_007D0360(A: Pointer): Byte;
begin
  Result := PC3Field8_009C(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0380; pattern=field_chain; not an original name/prototype
function sub_007D0380(A: Pointer): Byte;
begin
  Result := PC3Field8_009D(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D03D4; pattern=field_chain; not an original name/prototype
function sub_007D03D4(A: Pointer): Byte;
begin
  Result := PC3Field8_00A4(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D03F4; pattern=field_chain; not an original name/prototype
function sub_007D03F4(A: Pointer): Byte;
begin
  Result := PC3Field8_00A5(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0448; pattern=field_chain; not an original name/prototype
function sub_007D0448(A: Pointer): Byte;
begin
  Result := PC3Field8_00AD(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0468; pattern=field_chain; not an original name/prototype
function sub_007D0468(A: Pointer): Byte;
begin
  Result := PC3Field8_00AC(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0488; pattern=field_chain; not an original name/prototype
function sub_007D0488(A: Pointer): Byte;
begin
  Result := PC3Field8_00AE(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D04DC; pattern=field_chain; not an original name/prototype
function sub_007D04DC(A: Pointer): Byte;
begin
  Result := PC3Field8_00B4(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D04FC; pattern=field_chain; not an original name/prototype
function sub_007D04FC(A: Pointer): Byte;
begin
  Result := PC3Field8_00B5(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007D0550; pattern=field_chain; not an original name/prototype
function sub_007D0550(A: Pointer): Byte;
begin
  Result := PC3Field8_00BC(Pointer(PC3Field32_001C(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00579FAC; pattern=field_chain; not an original name/prototype
function sub_00579FAC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_013C(Pointer(PC3Field32_0208(A)^.Value))^.Value;
end;

// @native VA=$0057A2B4; pattern=field_chain; not an original name/prototype
function sub_0057A2B4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0140(Pointer(PC3Field32_0208(A)^.Value))^.Value;
end;

// @native VA=$007101F8; pattern=field_chain; not an original name/prototype
function sub_007101F8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B4(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00710228; pattern=field_chain; not an original name/prototype
function sub_00710228(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B8(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00710238; pattern=field_chain; not an original name/prototype
function sub_00710238(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B0(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00710248; pattern=field_chain; not an original name/prototype
function sub_00710248(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00CC(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00710270; pattern=field_chain; not an original name/prototype
function sub_00710270(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00BC(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00710294; pattern=field_chain; not an original name/prototype
function sub_00710294(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00D4(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007174B4; pattern=field_chain; not an original name/prototype
function sub_007174B4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0120(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007175C0; pattern=field_chain; not an original name/prototype
function sub_007175C0(A: Pointer): Byte;
begin
  Result := PC3Field8_00D2(Pointer(PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0074E640; pattern=field_chain; not an original name/prototype
function sub_0074E640(A: Pointer): Byte;
begin
  Result := PC3Field8_008C(Pointer(PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0074E660; pattern=field_chain; not an original name/prototype
function sub_0074E660(A: Pointer): Byte;
begin
  Result := PC3Field8_008D(Pointer(PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00777A20; pattern=field_chain; not an original name/prototype
function sub_00777A20(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B0(Pointer(PC3Field32_0100(A)^.Value))^.Value;
end;

// @native VA=$007C3328; pattern=field_chain; not an original name/prototype
function sub_007C3328(A: Pointer): Byte;
begin
  Result := PC3Field8_000C(Pointer(PC3Field32_0028(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007C3384; pattern=field_chain; not an original name/prototype
function sub_007C3384(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0024(Pointer(PC3Field32_0028(Pointer(PC3Field32_00C8(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007C749C; pattern=field_chain; not an original name/prototype
function sub_007C749C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00A4(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C76A8; pattern=field_chain; not an original name/prototype
function sub_007C76A8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00A0(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C76EC; pattern=field_chain; not an original name/prototype
function sub_007C76EC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00AC(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C770C; pattern=field_chain; not an original name/prototype
function sub_007C770C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B0(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C772C; pattern=field_chain; not an original name/prototype
function sub_007C772C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B4(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C774C; pattern=field_chain; not an original name/prototype
function sub_007C774C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00BC(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C7784; pattern=field_chain; not an original name/prototype
function sub_007C7784(A: Pointer): Byte;
begin
  Result := PC3Field8_00D0(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C7AA0; pattern=field_chain; not an original name/prototype
function sub_007C7AA0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00F0(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$007C7CD4; pattern=field_chain; not an original name/prototype
function sub_007C7CD4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00F4(Pointer(PC3Field32_00A4(A)^.Value))^.Value;
end;

// @native VA=$0081B914; pattern=field_chain; not an original name/prototype
function sub_0081B914(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0134(Pointer(PC3Field32_0174(A)^.Value))^.Value;
end;

// @native VA=$0081B930; pattern=field_chain; not an original name/prototype
function sub_0081B930(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0138(Pointer(PC3Field32_0174(A)^.Value))^.Value;
end;

// @native VA=$0052137C; pattern=constant_field_set; not an original name/prototype
procedure sub_0052137C(A: Pointer);
begin
  PC3Field8_0000(A)^.Value := $0;
  PC3Field8_0001(A)^.Value := $0;
  PC3Field8_0002(A)^.Value := $0;
end;

// @native VA=$0052D7C4; pattern=constant_field_set; not an original name/prototype
procedure sub_0052D7C4(A: Pointer);
begin
  PC3Field8_0000(A)^.Value := $0;
  PC3Field8_0001(A)^.Value := $0;
  PC3Field8_0002(A)^.Value := $0;
end;

// @native VA=$004D2B90; pattern=field_chain; not an original name/prototype
function sub_004D2B90(A: Pointer): Cardinal;
begin
  Result := PC3Field32_013C(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$004EAF48; pattern=field_chain; not an original name/prototype
function sub_004EAF48(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0090(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$004EAF54; pattern=field_chain; not an original name/prototype
function sub_004EAF54(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0094(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$0057C5F4; pattern=field_chain; not an original name/prototype
function sub_0057C5F4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00E4(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$0057C650; pattern=field_chain; not an original name/prototype
function sub_0057C650(A: Pointer): Byte;
begin
  Result := PC3Field8_00E0(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$005AD474; pattern=field_chain; not an original name/prototype
function sub_005AD474(A: Pointer): Byte;
begin
  Result := PC3Field8_0058(Pointer(PC3Field32_0090(A)^.Value))^.Value;
end;

// @native VA=$005AD500; pattern=field_chain; not an original name/prototype
function sub_005AD500(A: Pointer): Byte;
begin
  Result := PC3Field8_0058(Pointer(PC3Field32_0090(A)^.Value))^.Value;
end;

// @native VA=$005AD578; pattern=field_chain; not an original name/prototype
function sub_005AD578(A: Pointer): Cardinal;
begin
  Result := PC3Field32_005C(Pointer(PC3Field32_0090(A)^.Value))^.Value;
end;

// @native VA=$005B2D44; pattern=field_chain; not an original name/prototype
function sub_005B2D44(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(Pointer(PC3Field32_0088(A)^.Value))^.Value;
end;

// @native VA=$005DB29C; pattern=field_chain; not an original name/prototype
function sub_005DB29C(A: Pointer): Byte;
begin
  Result := PC3Field8_0064(Pointer(PC3Field32_0118(A)^.Value))^.Value;
end;

// @native VA=$005F616C; pattern=field_chain; not an original name/prototype
function sub_005F616C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_02B0(A)^.Value))^.Value;
end;

// @native VA=$0073EA14; pattern=field_chain; not an original name/prototype
function sub_0073EA14(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(Pointer(PC3Field32_005C(Pointer(PC3Field32_0004(A)^.Value))^.Value))^.Value;
end;

// @native VA=$00743E60; pattern=field_chain; not an original name/prototype
function sub_00743E60(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_00A0(A)^.Value))^.Value;
end;

// @native VA=$0074E5F4; pattern=field_chain; not an original name/prototype
function sub_0074E5F4(A: Pointer): Byte;
begin
  Result := PC3Field8_0056(Pointer(PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0074E60C; pattern=field_chain; not an original name/prototype
function sub_0074E60C(A: Pointer): Byte;
begin
  Result := PC3Field8_0054(Pointer(PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0074E624; pattern=field_chain; not an original name/prototype
function sub_0074E624(A: Pointer): Byte;
begin
  Result := PC3Field8_0055(Pointer(PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0074E670; pattern=field_chain; not an original name/prototype
function sub_0074E670(A: Pointer): Cardinal;
begin
  Result := PC3Field32_01AC(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$007710B4; pattern=field_chain; not an original name/prototype
function sub_007710B4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_039C(A)^.Value))^.Value;
end;

// @native VA=$007745D0; pattern=field_chain; not an original name/prototype
function sub_007745D0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0220(A)^.Value))^.Value;
end;

// @native VA=$0078E2EC; pattern=field_chain; not an original name/prototype
function sub_0078E2EC(A: Pointer): Byte;
begin
  Result := PC3Field8_0074(Pointer(PC3Field32_0034(Pointer(PC3Field32_0004(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0078F8BC; pattern=field_chain; not an original name/prototype
function sub_0078F8BC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0050(Pointer(PC3Field32_0034(A)^.Value))^.Value))^.Value;
end;

// @native VA=$0078F8C8; pattern=field_chain; not an original name/prototype
function sub_0078F8C8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(Pointer(PC3Field32_005C(Pointer(PC3Field32_0034(A)^.Value))^.Value))^.Value;
end;

// @native VA=$007B5190; pattern=field_chain; not an original name/prototype
function sub_007B5190(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0180(A)^.Value))^.Value;
end;

// @native VA=$007B5424; pattern=field_chain; not an original name/prototype
function sub_007B5424(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_017C(A)^.Value))^.Value;
end;

// @native VA=$007BDF54; pattern=field_chain; not an original name/prototype
function sub_007BDF54(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_00D0(A)^.Value))^.Value;
end;

// @native VA=$0081872C; pattern=field_chain; not an original name/prototype
function sub_0081872C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_00A8(A)^.Value))^.Value;
end;

// @native VA=$0086C8C4; pattern=field_chain; not an original name/prototype
function sub_0086C8C4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0038(Pointer(PC3Field32_0210(A)^.Value))^.Value;
end;

// @native VA=$008890E4; pattern=field_chain; not an original name/prototype
function sub_008890E4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(Pointer(PC3Field32_003C(A)^.Value))^.Value))^.Value;
end;

// @native VA=$008B5274; pattern=field_chain; not an original name/prototype
function sub_008B5274(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0290(A)^.Value))^.Value;
end;

// @native VA=$008C071C; pattern=field_chain; not an original name/prototype
function sub_008C071C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_065C(A)^.Value))^.Value;
end;

// @native VA=$0051B298; pattern=constant_field_set; not an original name/prototype
procedure sub_0051B298(A: Pointer);
begin
  PC3Field8_0000(A)^.Value := $0;
  PC3Field8_0001(A)^.Value := $0;
end;

// @native VA=$0070EA28; pattern=constant_field_set; not an original name/prototype
procedure sub_0070EA28(A: Pointer);
begin
  PC3Field8_00FA(A)^.Value := $1;
end;

// @native VA=$008127D8; pattern=constant_field_set; not an original name/prototype
procedure sub_008127D8(A: Pointer);
begin
  PC3Field8_00C8(A)^.Value := $0;
end;

// @native VA=$008BF7BC; pattern=constant_field_set; not an original name/prototype
procedure sub_008BF7BC(A: Pointer);
begin
  PC3Field8_0E8C(A)^.Value := $4;
end;

// @native VA=$008EB1E8; pattern=constant_field_set; not an original name/prototype
procedure sub_008EB1E8(A: Pointer);
begin
  PC3Field8_0370(A)^.Value := $1;
end;

// @native VA=$004C60B8; pattern=field_chain; not an original name/prototype
function sub_004C60B8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$004EEC64; pattern=field_chain; not an original name/prototype
function sub_004EEC64(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$004F56B0; pattern=field_chain; not an original name/prototype
function sub_004F56B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$004FB930; pattern=field_chain; not an original name/prototype
function sub_004FB930(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0060(A)^.Value))^.Value;
end;

// @native VA=$0051944C; pattern=field_chain; not an original name/prototype
function sub_0051944C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0034(A)^.Value))^.Value;
end;

// @native VA=$0051CC94; pattern=field_chain; not an original name/prototype
function sub_0051CC94(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0060(A)^.Value))^.Value;
end;

// @native VA=$0051F980; pattern=field_chain; not an original name/prototype
function sub_0051F980(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0050(A)^.Value))^.Value;
end;

// @native VA=$00520078; pattern=field_chain; not an original name/prototype
function sub_00520078(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_001C(A)^.Value))^.Value;
end;

// @native VA=$005200B4; pattern=field_chain; not an original name/prototype
function sub_005200B4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$005200F0; pattern=field_chain; not an original name/prototype
function sub_005200F0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0020(A)^.Value))^.Value;
end;

// @native VA=$0052012C; pattern=field_chain; not an original name/prototype
function sub_0052012C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0024(A)^.Value))^.Value;
end;

// @native VA=$00520F94; pattern=field_chain; not an original name/prototype
function sub_00520F94(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0038(A)^.Value))^.Value;
end;

// @native VA=$005221D4; pattern=field_chain; not an original name/prototype
function sub_005221D4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$005225CC; pattern=field_chain; not an original name/prototype
function sub_005225CC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0052E9EC; pattern=field_chain; not an original name/prototype
function sub_0052E9EC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0053C20C; pattern=field_chain; not an original name/prototype
function sub_0053C20C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$0053E550; pattern=field_chain; not an original name/prototype
function sub_0053E550(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00546B4C; pattern=field_chain; not an original name/prototype
function sub_00546B4C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0056174C; pattern=field_chain; not an original name/prototype
function sub_0056174C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00562434; pattern=field_chain; not an original name/prototype
function sub_00562434(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$00567AF8; pattern=field_chain; not an original name/prototype
function sub_00567AF8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00567B00; pattern=field_chain; not an original name/prototype
function sub_00567B00(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0056A934; pattern=field_chain; not an original name/prototype
function sub_0056A934(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00572B6C; pattern=field_chain; not an original name/prototype
function sub_00572B6C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00572B78; pattern=field_chain; not an original name/prototype
function sub_00572B78(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00573BE4; pattern=field_chain; not an original name/prototype
function sub_00573BE4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00574A00; pattern=field_chain; not an original name/prototype
function sub_00574A00(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0057611C; pattern=field_chain; not an original name/prototype
function sub_0057611C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00576250; pattern=field_chain; not an original name/prototype
function sub_00576250(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0057CE58; pattern=field_chain; not an original name/prototype
function sub_0057CE58(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0040(Pointer(PC3Field32_0034(A)^.Value))^.Value;
end;

// @native VA=$0057CE6C; pattern=field_chain; not an original name/prototype
function sub_0057CE6C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0044(Pointer(PC3Field32_0034(A)^.Value))^.Value;
end;

// @native VA=$0057CE80; pattern=field_chain; not an original name/prototype
function sub_0057CE80(A: Pointer): Byte;
begin
  Result := PC3Field8_005B(Pointer(PC3Field32_0034(A)^.Value))^.Value;
end;

// @native VA=$00585A24; pattern=field_chain; not an original name/prototype
function sub_00585A24(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00596ED4; pattern=field_chain; not an original name/prototype
function sub_00596ED4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$00599B04; pattern=field_chain; not an original name/prototype
function sub_00599B04(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$005AC674; pattern=field_chain; not an original name/prototype
function sub_005AC674(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0060(A)^.Value))^.Value;
end;

// @native VA=$005B362C; pattern=field_chain; not an original name/prototype
function sub_005B362C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$005B36B4; pattern=field_chain; not an original name/prototype
function sub_005B36B4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$005B395C; pattern=field_chain; not an original name/prototype
function sub_005B395C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$005BAAA8; pattern=field_chain; not an original name/prototype
function sub_005BAAA8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$005BAB34; pattern=field_chain; not an original name/prototype
function sub_005BAB34(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$005BB308; pattern=field_chain; not an original name/prototype
function sub_005BB308(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0040(A)^.Value))^.Value;
end;

// @native VA=$005DE0BC; pattern=field_chain; not an original name/prototype
function sub_005DE0BC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$005DF6C8; pattern=field_chain; not an original name/prototype
function sub_005DF6C8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$005E19B0; pattern=field_chain; not an original name/prototype
function sub_005E19B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$005E26E8; pattern=field_chain; not an original name/prototype
function sub_005E26E8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$005EFDBC; pattern=field_chain; not an original name/prototype
function sub_005EFDBC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$00614ED0; pattern=field_chain; not an original name/prototype
function sub_00614ED0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$00617E80; pattern=field_chain; not an original name/prototype
function sub_00617E80(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00622824; pattern=field_chain; not an original name/prototype
function sub_00622824(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$006256EC; pattern=field_chain; not an original name/prototype
function sub_006256EC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$00629F00; pattern=field_chain; not an original name/prototype
function sub_00629F00(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0062B77C; pattern=field_chain; not an original name/prototype
function sub_0062B77C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$006D2B5C; pattern=field_chain; not an original name/prototype
function sub_006D2B5C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$006D67DC; pattern=field_chain; not an original name/prototype
function sub_006D67DC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710068; pattern=field_chain; not an original name/prototype
function sub_00710068(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0050(A)^.Value))^.Value;
end;

// @native VA=$007101F0; pattern=field_chain; not an original name/prototype
function sub_007101F0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0034(Pointer(PC3Field32_0058(A)^.Value))^.Value;
end;

// @native VA=$00710208; pattern=field_chain; not an original name/prototype
function sub_00710208(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710210; pattern=field_chain; not an original name/prototype
function sub_00710210(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710220; pattern=field_chain; not an original name/prototype
function sub_00710220(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0020(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710258; pattern=field_chain; not an original name/prototype
function sub_00710258(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0034(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710260; pattern=field_chain; not an original name/prototype
function sub_00710260(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0038(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00710268; pattern=field_chain; not an original name/prototype
function sub_00710268(A: Pointer): Cardinal;
begin
  Result := PC3Field32_003C(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$007102A4; pattern=field_chain; not an original name/prototype
function sub_007102A4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0040(Pointer(PC3Field32_005C(A)^.Value))^.Value;
end;

// @native VA=$00739C20; pattern=field_chain; not an original name/prototype
function sub_00739C20(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0050(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$0073B8DC; pattern=field_chain; not an original name/prototype
function sub_0073B8DC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075380C; pattern=field_chain; not an original name/prototype
function sub_0075380C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_005C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$0075C370; pattern=field_chain; not an original name/prototype
function sub_0075C370(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$0075C378; pattern=field_chain; not an original name/prototype
function sub_0075C378(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0075C380; pattern=field_chain; not an original name/prototype
function sub_0075C380(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$0075D1C8; pattern=field_chain; not an original name/prototype
function sub_0075D1C8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075E0F4; pattern=field_chain; not an original name/prototype
function sub_0075E0F4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$0075F938; pattern=field_chain; not an original name/prototype
function sub_0075F938(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0020(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075F960; pattern=field_chain; not an original name/prototype
function sub_0075F960(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0024(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075F988; pattern=field_chain; not an original name/prototype
function sub_0075F988(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0028(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075F9B0; pattern=field_chain; not an original name/prototype
function sub_0075F9B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_002C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075F9D8; pattern=field_chain; not an original name/prototype
function sub_0075F9D8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0030(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075FA00; pattern=field_chain; not an original name/prototype
function sub_0075FA00(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0034(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075FA28; pattern=field_chain; not an original name/prototype
function sub_0075FA28(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0038(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075FA50; pattern=field_chain; not an original name/prototype
function sub_0075FA50(A: Pointer): Cardinal;
begin
  Result := PC3Field32_003C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0075FA78; pattern=field_chain; not an original name/prototype
function sub_0075FA78(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0040(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00767FF0; pattern=field_chain; not an original name/prototype
function sub_00767FF0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0034(A)^.Value))^.Value;
end;

// @native VA=$007680CC; pattern=field_chain; not an original name/prototype
function sub_007680CC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0038(A)^.Value))^.Value;
end;

// @native VA=$0078A374; pattern=field_chain; not an original name/prototype
function sub_0078A374(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0078DBD4; pattern=field_chain; not an original name/prototype
function sub_0078DBD4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$0078DEF8; pattern=field_chain; not an original name/prototype
function sub_0078DEF8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$0078E100; pattern=field_chain; not an original name/prototype
function sub_0078E100(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$0078E460; pattern=field_chain; not an original name/prototype
function sub_0078E460(A: Pointer): Byte;
begin
  Result := PC3Field8_0009(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$0078E468; pattern=field_chain; not an original name/prototype
function sub_0078E468(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0018(A)^.Value))^.Value;
end;

// @native VA=$0078EB70; pattern=field_chain; not an original name/prototype
function sub_0078EB70(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$0078EBD0; pattern=field_chain; not an original name/prototype
function sub_0078EBD0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$0078FFF4; pattern=field_chain; not an original name/prototype
function sub_0078FFF4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$0079AF6C; pattern=field_chain; not an original name/prototype
function sub_0079AF6C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$007A4B0C; pattern=field_chain; not an original name/prototype
function sub_007A4B0C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$007A4E88; pattern=field_chain; not an original name/prototype
function sub_007A4E88(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$007B049C; pattern=field_chain; not an original name/prototype
function sub_007B049C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$007B1F4C; pattern=field_chain; not an original name/prototype
function sub_007B1F4C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$007D1E20; pattern=field_chain; not an original name/prototype
function sub_007D1E20(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$007E6E84; pattern=field_chain; not an original name/prototype
function sub_007E6E84(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0080CA14; pattern=field_chain; not an original name/prototype
function sub_0080CA14(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0081881C; pattern=field_chain; not an original name/prototype
function sub_0081881C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_001C(A)^.Value))^.Value;
end;

// @native VA=$0081FBC4; pattern=field_chain; not an original name/prototype
function sub_0081FBC4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_002C(A)^.Value))^.Value;
end;

// @native VA=$0082E3DC; pattern=field_chain; not an original name/prototype
function sub_0082E3DC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$008364A4; pattern=field_chain; not an original name/prototype
function sub_008364A4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0083F088; pattern=field_chain; not an original name/prototype
function sub_0083F088(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$00843E5C; pattern=field_chain; not an original name/prototype
function sub_00843E5C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$008442B0; pattern=field_chain; not an original name/prototype
function sub_008442B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0084E098; pattern=field_chain; not an original name/prototype
function sub_0084E098(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0040(A)^.Value))^.Value;
end;

// @native VA=$008534C4; pattern=field_chain; not an original name/prototype
function sub_008534C4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00859110; pattern=field_chain; not an original name/prototype
function sub_00859110(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00859E74; pattern=field_chain; not an original name/prototype
function sub_00859E74(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$0085A864; pattern=field_chain; not an original name/prototype
function sub_0085A864(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0086122C; pattern=field_chain; not an original name/prototype
function sub_0086122C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$00863B54; pattern=field_chain; not an original name/prototype
function sub_00863B54(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0014(A)^.Value))^.Value;
end;

// @native VA=$0086E5E4; pattern=field_chain; not an original name/prototype
function sub_0086E5E4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_004C(A)^.Value))^.Value;
end;

// @native VA=$008700B0; pattern=field_chain; not an original name/prototype
function sub_008700B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00872228; pattern=field_chain; not an original name/prototype
function sub_00872228(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$008726CC; pattern=field_chain; not an original name/prototype
function sub_008726CC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$00883194; pattern=field_chain; not an original name/prototype
function sub_00883194(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_004C(A)^.Value))^.Value;
end;

// @native VA=$008831C0; pattern=field_chain; not an original name/prototype
function sub_008831C0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0038(Pointer(PC3Field32_0068(A)^.Value))^.Value;
end;

// @native VA=$00888F00; pattern=field_chain; not an original name/prototype
function sub_00888F00(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0089339C; pattern=field_chain; not an original name/prototype
function sub_0089339C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0024(A)^.Value))^.Value;
end;

// @native VA=$008959B0; pattern=field_chain; not an original name/prototype
function sub_008959B0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$0089909C; pattern=field_chain; not an original name/prototype
function sub_0089909C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$0089CDD8; pattern=field_chain; not an original name/prototype
function sub_0089CDD8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_0004(A)^.Value))^.Value;
end;

// @native VA=$008A0C30; pattern=field_chain; not an original name/prototype
function sub_008A0C30(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_001C(A)^.Value))^.Value;
end;

// @native VA=$008A0C38; pattern=field_chain; not an original name/prototype
function sub_008A0C38(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0010(Pointer(PC3Field32_001C(A)^.Value))^.Value;
end;

// @native VA=$008A0C40; pattern=field_chain; not an original name/prototype
function sub_008A0C40(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(Pointer(PC3Field32_001C(A)^.Value))^.Value;
end;

// @native VA=$008A0C54; pattern=field_chain; not an original name/prototype
function sub_008A0C54(A: Pointer): Byte;
begin
  Result := PC3Field8_0048(Pointer(PC3Field32_000C(A)^.Value))^.Value;
end;

// @native VA=$008A6BE8; pattern=field_chain; not an original name/prototype
function sub_008A6BE8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0010(A)^.Value))^.Value;
end;

// @native VA=$008D1368; pattern=field_chain; not an original name/prototype
function sub_008D1368(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0008(Pointer(PC3Field32_0030(A)^.Value))^.Value;
end;

// @native VA=$0089DED4; pattern=field_chain; not an original name/prototype
function sub_0089DED4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0000(Pointer(PC3Field32_0008(A)^.Value))^.Value;
end;

// @native VA=$0054171C; pattern=constant_field_set; not an original name/prototype
procedure sub_0054171C(A: Pointer);
begin
  PC3Field8_0008(A)^.Value := $0;
end;

// @native VA=$0076A31C; pattern=constant_field_set; not an original name/prototype
procedure sub_0076A31C(A: Pointer);
begin
  PC3Field8_0018(A)^.Value := $0;
end;

// @native VA=$0076A630; pattern=constant_field_set; not an original name/prototype
procedure sub_0076A630(A: Pointer);
begin
  PC3Field8_0018(A)^.Value := $0;
end;

// @native VA=$0076A99C; pattern=constant_field_set; not an original name/prototype
procedure sub_0076A99C(A: Pointer);
begin
  PC3Field8_0018(A)^.Value := $0;
end;

// @native VA=$007A4A6C; pattern=constant_field_set; not an original name/prototype
procedure sub_007A4A6C(A: Pointer);
begin
  PC3Field8_0010(A)^.Value := $0;
end;

// @native VA=$007A4A88; pattern=constant_field_set; not an original name/prototype
procedure sub_007A4A88(A: Pointer);
begin
  PC3Field8_0020(A)^.Value := $0;
end;

// @native VA=$008BFCB8; pattern=constant_field_set; not an original name/prototype
procedure sub_008BFCB8(A: Pointer);
begin
  PC3Field8_0069(A)^.Value := $A;
end;

// @native VA=$008D1D08; pattern=constant_field_set; not an original name/prototype
procedure sub_008D1D08(A: Pointer);
begin
  PC3Field8_0040(A)^.Value := $2;
end;

// @native VA=$008D1D10; pattern=constant_field_set; not an original name/prototype
procedure sub_008D1D10(A: Pointer);
begin
  PC3Field8_0040(A)^.Value := $1;
end;

// @native VA=$008D1D18; pattern=constant_field_set; not an original name/prototype
procedure sub_008D1D18(A: Pointer);
begin
  PC3Field8_0040(A)^.Value := $0;
end;
end.

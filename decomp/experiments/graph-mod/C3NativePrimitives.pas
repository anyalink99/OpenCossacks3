unit C3NativePrimitives;
interface
type
  C3PU8 = ^Byte;
  C3PU16 = ^Word;
  C3PU32 = ^Cardinal;
  C3Field16_0012 = packed record
    Padding: array[0..17] of Byte;
    Value: Word;
  end;
  PC3Field16_0012 = ^C3Field16_0012;
  C3Field16_0014 = packed record
    Padding: array[0..19] of Byte;
    Value: Word;
  end;
  PC3Field16_0014 = ^C3Field16_0014;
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
  C3Field32_0048 = packed record
    Padding: array[0..71] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0048 = ^C3Field32_0048;
  C3Field32_004C = packed record
    Padding: array[0..75] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_004C = ^C3Field32_004C;
  C3Field32_0058 = packed record
    Padding: array[0..87] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0058 = ^C3Field32_0058;
  C3Field32_0068 = packed record
    Padding: array[0..103] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0068 = ^C3Field32_0068;
  C3Field32_006C = packed record
    Padding: array[0..107] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_006C = ^C3Field32_006C;
  C3Field32_0070 = packed record
    Padding: array[0..111] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0070 = ^C3Field32_0070;
  C3Field32_0078 = packed record
    Padding: array[0..119] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0078 = ^C3Field32_0078;
  C3Field32_007C = packed record
    Padding: array[0..123] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_007C = ^C3Field32_007C;
  C3Field32_0088 = packed record
    Padding: array[0..135] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0088 = ^C3Field32_0088;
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
  C3Field32_00B4 = packed record
    Padding: array[0..179] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00B4 = ^C3Field32_00B4;
  C3Field32_00C0 = packed record
    Padding: array[0..191] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00C0 = ^C3Field32_00C0;
  C3Field32_00D4 = packed record
    Padding: array[0..211] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00D4 = ^C3Field32_00D4;
  C3Field32_00E0 = packed record
    Padding: array[0..223] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_00E0 = ^C3Field32_00E0;
  C3Field32_0108 = packed record
    Padding: array[0..263] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0108 = ^C3Field32_0108;
  C3Field32_010C = packed record
    Padding: array[0..267] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_010C = ^C3Field32_010C;
  C3Field32_018C = packed record
    Padding: array[0..395] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_018C = ^C3Field32_018C;
  C3Field32_0194 = packed record
    Padding: array[0..403] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0194 = ^C3Field32_0194;
  C3Field32_0198 = packed record
    Padding: array[0..407] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0198 = ^C3Field32_0198;
  C3Field32_0208 = packed record
    Padding: array[0..519] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0208 = ^C3Field32_0208;
  C3Field32_0240 = packed record
    Padding: array[0..575] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0240 = ^C3Field32_0240;
  C3Field32_0250 = packed record
    Padding: array[0..591] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0250 = ^C3Field32_0250;
  C3Field32_0268 = packed record
    Padding: array[0..615] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0268 = ^C3Field32_0268;
  C3Field32_0298 = packed record
    Padding: array[0..663] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0298 = ^C3Field32_0298;
  C3Field32_035C = packed record
    Padding: array[0..859] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_035C = ^C3Field32_035C;
  C3Field32_0E88 = packed record
    Padding: array[0..3719] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_0E88 = ^C3Field32_0E88;
  C3Field32_DBF0 = packed record
    Padding: array[0..56303] of Byte;
    Value: Cardinal;
  end;
  PC3Field32_DBF0 = ^C3Field32_DBF0;
  C3Field8_0007 = packed record
    Padding: array[0..6] of Byte;
    Value: Byte;
  end;
  PC3Field8_0007 = ^C3Field8_0007;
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
  C3Field8_0014 = packed record
    Padding: array[0..19] of Byte;
    Value: Byte;
  end;
  PC3Field8_0014 = ^C3Field8_0014;
  C3Field8_0016 = packed record
    Padding: array[0..21] of Byte;
    Value: Byte;
  end;
  PC3Field8_0016 = ^C3Field8_0016;
  C3Field8_0018 = packed record
    Padding: array[0..23] of Byte;
    Value: Byte;
  end;
  PC3Field8_0018 = ^C3Field8_0018;
  C3Field8_0019 = packed record
    Padding: array[0..24] of Byte;
    Value: Byte;
  end;
  PC3Field8_0019 = ^C3Field8_0019;
  C3Field8_001A = packed record
    Padding: array[0..25] of Byte;
    Value: Byte;
  end;
  PC3Field8_001A = ^C3Field8_001A;
  C3Field8_001C = packed record
    Padding: array[0..27] of Byte;
    Value: Byte;
  end;
  PC3Field8_001C = ^C3Field8_001C;
  C3Field8_0038 = packed record
    Padding: array[0..55] of Byte;
    Value: Byte;
  end;
  PC3Field8_0038 = ^C3Field8_0038;
  C3Field8_003A = packed record
    Padding: array[0..57] of Byte;
    Value: Byte;
  end;
  PC3Field8_003A = ^C3Field8_003A;
  C3Field8_003C = packed record
    Padding: array[0..59] of Byte;
    Value: Byte;
  end;
  PC3Field8_003C = ^C3Field8_003C;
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
  C3Field8_0049 = packed record
    Padding: array[0..72] of Byte;
    Value: Byte;
  end;
  PC3Field8_0049 = ^C3Field8_0049;
  C3Field8_004C = packed record
    Padding: array[0..75] of Byte;
    Value: Byte;
  end;
  PC3Field8_004C = ^C3Field8_004C;
  C3Field8_0050 = packed record
    Padding: array[0..79] of Byte;
    Value: Byte;
  end;
  PC3Field8_0050 = ^C3Field8_0050;
  C3Field8_0061 = packed record
    Padding: array[0..96] of Byte;
    Value: Byte;
  end;
  PC3Field8_0061 = ^C3Field8_0061;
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
  C3Field8_0085 = packed record
    Padding: array[0..132] of Byte;
    Value: Byte;
  end;
  PC3Field8_0085 = ^C3Field8_0085;
  C3Field8_0086 = packed record
    Padding: array[0..133] of Byte;
    Value: Byte;
  end;
  PC3Field8_0086 = ^C3Field8_0086;
  C3Field8_0087 = packed record
    Padding: array[0..134] of Byte;
    Value: Byte;
  end;
  PC3Field8_0087 = ^C3Field8_0087;
  C3Field8_0090 = packed record
    Padding: array[0..143] of Byte;
    Value: Byte;
  end;
  PC3Field8_0090 = ^C3Field8_0090;
  C3Field8_0099 = packed record
    Padding: array[0..152] of Byte;
    Value: Byte;
  end;
  PC3Field8_0099 = ^C3Field8_0099;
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
  C3Field8_00A6 = packed record
    Padding: array[0..165] of Byte;
    Value: Byte;
  end;
  PC3Field8_00A6 = ^C3Field8_00A6;
  C3Field8_00A8 = packed record
    Padding: array[0..167] of Byte;
    Value: Byte;
  end;
  PC3Field8_00A8 = ^C3Field8_00A8;
  C3Field8_00B8 = packed record
    Padding: array[0..183] of Byte;
    Value: Byte;
  end;
  PC3Field8_00B8 = ^C3Field8_00B8;
  C3Field8_00B9 = packed record
    Padding: array[0..184] of Byte;
    Value: Byte;
  end;
  PC3Field8_00B9 = ^C3Field8_00B9;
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
  C3Field8_00BE = packed record
    Padding: array[0..189] of Byte;
    Value: Byte;
  end;
  PC3Field8_00BE = ^C3Field8_00BE;
  C3Field8_00BF = packed record
    Padding: array[0..190] of Byte;
    Value: Byte;
  end;
  PC3Field8_00BF = ^C3Field8_00BF;
  C3Field8_00D0 = packed record
    Padding: array[0..207] of Byte;
    Value: Byte;
  end;
  PC3Field8_00D0 = ^C3Field8_00D0;
  C3Field8_00D4 = packed record
    Padding: array[0..211] of Byte;
    Value: Byte;
  end;
  PC3Field8_00D4 = ^C3Field8_00D4;
  C3Field8_00F1 = packed record
    Padding: array[0..240] of Byte;
    Value: Byte;
  end;
  PC3Field8_00F1 = ^C3Field8_00F1;
  C3Field8_0104 = packed record
    Padding: array[0..259] of Byte;
    Value: Byte;
  end;
  PC3Field8_0104 = ^C3Field8_0104;
  C3Field8_0149 = packed record
    Padding: array[0..328] of Byte;
    Value: Byte;
  end;
  PC3Field8_0149 = ^C3Field8_0149;
  C3Field8_01C8 = packed record
    Padding: array[0..455] of Byte;
    Value: Byte;
  end;
  PC3Field8_01C8 = ^C3Field8_01C8;
  C3Field8_0219 = packed record
    Padding: array[0..536] of Byte;
    Value: Byte;
  end;
  PC3Field8_0219 = ^C3Field8_0219;
  C3Field8_0264 = packed record
    Padding: array[0..611] of Byte;
    Value: Byte;
  end;
  PC3Field8_0264 = ^C3Field8_0264;
  C3Field8_0298 = packed record
    Padding: array[0..663] of Byte;
    Value: Byte;
  end;
  PC3Field8_0298 = ^C3Field8_0298;
  C3Field8_02F2 = packed record
    Padding: array[0..753] of Byte;
    Value: Byte;
  end;
  PC3Field8_02F2 = ^C3Field8_02F2;
  C3Field8_02F3 = packed record
    Padding: array[0..754] of Byte;
    Value: Byte;
  end;
  PC3Field8_02F3 = ^C3Field8_02F3;
  C3Field8_DBF4 = packed record
    Padding: array[0..56307] of Byte;
    Value: Byte;
  end;
  PC3Field8_DBF4 = ^C3Field8_DBF4;
  C3Field8_DBFC = packed record
    Padding: array[0..56315] of Byte;
    Value: Byte;
  end;
  PC3Field8_DBFC = ^C3Field8_DBFC;
procedure sub_00553934(A: Pointer; Value: Cardinal);
procedure sub_0058DE50(A: Pointer; Value: Cardinal);
procedure sub_005909D4(A: Pointer; Value: Byte);
procedure sub_005A9D14(A: Pointer; Value: Cardinal);
procedure sub_005E92F8(A: Pointer; Value: Cardinal);
procedure sub_00735B64(A: Pointer; Value: Byte);
procedure sub_00740768(A: Pointer; Value: Byte);
procedure sub_007707C8(A: Pointer; Value: Cardinal);
procedure sub_00771CDC(A: Pointer; Value: Cardinal);
procedure sub_007775DC(A: Pointer; Value: Cardinal);
procedure sub_007775E4(A: Pointer; Value: Cardinal);
procedure sub_007775EC(A: Pointer; Value: Cardinal);
procedure sub_007A8C0C(A: Pointer; Value: Byte);
procedure sub_007BDF10(A: Pointer; Value: Byte);
procedure sub_00803094(A: Pointer; Value: Cardinal);
procedure sub_0080309C(A: Pointer; Value: Byte);
procedure sub_008030E4(A: Pointer; Value: Byte);
procedure sub_00803148(A: Pointer; Value: Byte);
procedure sub_008133C8(A: Pointer; Value: Cardinal);
procedure sub_00822024(A: Pointer; Value: Byte);
procedure sub_008687C0(A: Pointer; Value: Cardinal);
procedure sub_008687C8(A: Pointer; Value: Cardinal);
procedure sub_0086BF38(A: Pointer; Value: Cardinal);
procedure sub_0086BF40(A: Pointer; Value: Cardinal);
procedure sub_00876C54(A: Pointer; Value: Byte);
procedure sub_00876C5C(A: Pointer; Value: Byte);
procedure sub_00876C64(A: Pointer; Value: Byte);
procedure sub_00876C6C(A: Pointer; Value: Byte);
procedure sub_008BCF18(A: Pointer; Value: Byte);
procedure sub_008BCF20(A: Pointer; Value: Byte);
procedure sub_0058EC00(A: Pointer; Value: Word);
procedure sub_0058EC08(A: Pointer; Value: Word);
procedure sub_00509210(A: Pointer; Value: Byte);
procedure sub_0050AE48(A: Pointer; Value: Byte);
procedure sub_00515E20(A: Pointer; Value: Byte);
procedure sub_0051603C(A: Pointer; Value: Cardinal);
procedure sub_0051D47C(A: Pointer; Value: Cardinal);
procedure sub_0051D480(A: Pointer; Value: Cardinal);
procedure sub_0055CE04(A: Pointer; Value: Cardinal);
procedure sub_00576E30(A: Pointer; Value: Cardinal);
procedure sub_0058B680(A: Pointer; Value: Byte);
procedure sub_0058B684(A: Pointer; Value: Byte);
procedure sub_0058B688(A: Pointer; Value: Byte);
procedure sub_0058B69C(A: Pointer; Value: Cardinal);
procedure sub_0058B6A0(A: Pointer; Value: Cardinal);
procedure sub_0058B6A4(A: Pointer; Value: Cardinal);
procedure sub_0058B6A8(A: Pointer; Value: Cardinal);
procedure sub_0058EBFC(A: Pointer; Value: Byte);
procedure sub_0058ED04(A: Pointer; Value: Byte);
procedure sub_00592BB8(A: Pointer; Value: Cardinal);
procedure sub_00595074(A: Pointer; Value: Cardinal);
procedure sub_00599888(A: Pointer; Value: Cardinal);
procedure sub_0059988C(A: Pointer; Value: Cardinal);
procedure sub_00599900(A: Pointer; Value: Byte);
procedure sub_005A68BC(A: Pointer; Value: Byte);
procedure sub_00705D34(A: Pointer; Value: Cardinal);
procedure sub_0073E6C0(A: Pointer; Value: Byte);
procedure sub_0078E444(A: Pointer; Value: Byte);
procedure sub_007B1F54(A: Pointer; Value: Cardinal);
procedure sub_007B5430(A: Pointer; Value: Byte);
procedure sub_0080C9E4(A: Pointer; Value: Cardinal);
procedure sub_00860F78(A: Pointer; Value: Byte);
procedure sub_0086479C(A: Pointer; Value: Cardinal);
procedure sub_0086FD30(A: Pointer; Value: Cardinal);
procedure sub_008BCFAC(A: Pointer; Value: Cardinal);
procedure sub_008BFCB4(A: Pointer; Value: Byte);
procedure sub_008DE828(A: Pointer; Value: Cardinal);
procedure sub_008E71C8(A: Pointer; Value: Byte);
procedure sub_008E71E4(A: Pointer; Value: Byte);
function sub_004CEE64(A: Pointer): Byte;
function sub_004D1860(A: Pointer): Cardinal;
function sub_004D1868(A: Pointer): Cardinal;
function sub_00509C98(A: Pointer): Cardinal;
function sub_0055392C(A: Pointer): Cardinal;
function sub_0056DD68(A: Pointer): Byte;
function sub_0057145C(A: Pointer): Byte;
function sub_00571464(A: Pointer): Byte;
function sub_0057146C(A: Pointer): Byte;
function sub_00571474(A: Pointer): Cardinal;
function sub_0057C9EC(A: Pointer): Byte;
function sub_0057D3A8(A: Pointer): Byte;
function sub_005E600C(A: Pointer): Cardinal;
function sub_005EA0C4(A: Pointer): Byte;
function sub_007047AC(A: Pointer): Byte;
function sub_0074148C(A: Pointer): Byte;
function sub_00742094(A: Pointer): Byte;
function sub_00771CE4(A: Pointer): Cardinal;
function sub_0081EA70(A: Pointer): Cardinal;
function sub_00834564(A: Pointer): Cardinal;
function sub_008345BC(A: Pointer): Byte;
function sub_00834614(A: Pointer): Byte;
function sub_0083466C(A: Pointer): Byte;
function sub_0088F9F4(A: Pointer): Byte;
function sub_008BB7CC(A: Pointer): Byte;
function sub_008BFCA4(A: Pointer): Cardinal;
function sub_008C0AB0(A: Pointer): Cardinal;
function sub_008DE714(A: Pointer): Cardinal;
function sub_008BFCAC(A: Pointer): Cardinal;
function sub_004C3D9C(A: Pointer): Cardinal;
function sub_004CACA0(A: Pointer): Cardinal;
function sub_004CC3B0(A: Pointer): Byte;
function sub_004EA3FC(A: Pointer): Cardinal;
function sub_004EA41C(A: Pointer): Cardinal;
function sub_004EE5EC(A: Pointer): Cardinal;
function sub_004EE804(A: Pointer): Cardinal;
function sub_004F2210(A: Pointer): Cardinal;
function sub_004F2230(A: Pointer): Cardinal;
function sub_004F2C14(A: Pointer): Cardinal;
function sub_004F2C28(A: Pointer): Cardinal;
function sub_0051311C(A: Pointer): Cardinal;
function sub_005134B8(A: Pointer): Cardinal;
function sub_00514CDC(A: Pointer): Cardinal;
function sub_00516980(A: Pointer): Byte;
function sub_0051D3F8(A: Pointer): Cardinal;
function sub_00556034(A: Pointer): Cardinal;
function sub_00571FAC(A: Pointer): Cardinal;
function sub_00572B74(A: Pointer): Cardinal;
function sub_00573AD8(A: Pointer): Cardinal;
function sub_00573DD8(A: Pointer): Cardinal;
function sub_005794B8(A: Pointer): Cardinal;
function sub_0057C5A4(A: Pointer): Cardinal;
function sub_0057C964(A: Pointer): Byte;
function sub_0057C998(A: Pointer): Cardinal;
function sub_00593D44(A: Pointer): Cardinal;
function sub_00593D48(A: Pointer): Cardinal;
function sub_00597E0C(A: Pointer): Cardinal;
function sub_00597F88(A: Pointer): Byte;
function sub_005A5784(A: Pointer): Cardinal;
function sub_005B06A8(A: Pointer): Cardinal;
function sub_00604B30(A: Pointer): Cardinal;
function sub_00605908(A: Pointer): Cardinal;
function sub_006D5A90(A: Pointer): Byte;
function sub_006ECC0C(A: Pointer): Byte;
function sub_007101EC(A: Pointer): Cardinal;
function sub_00736B08(A: Pointer): Cardinal;
function sub_0073EA68(A: Pointer): Byte;
function sub_007413D0(A: Pointer): Byte;
function sub_007604F8(A: Pointer): Cardinal;
function sub_0083E724(A: Pointer): Cardinal;
function sub_00849430(A: Pointer): Cardinal;
function sub_008647A0(A: Pointer): Cardinal;
function sub_00871334(A: Pointer): Byte;
function sub_00890818(A: Pointer): Cardinal;
function sub_0089C6FC(A: Pointer): Cardinal;
function sub_0089C720(A: Pointer): Cardinal;
function sub_008A0FFC(A: Pointer): Cardinal;
function sub_008A5EDC(A: Pointer): Cardinal;
function sub_008A5EE0(A: Pointer): Cardinal;
function sub_008A7EAC(A: Pointer): Cardinal;
function sub_008AC1C8(A: Pointer): Cardinal;
function sub_008D61D4(A: Pointer): Cardinal;
function sub_008D61D8(A: Pointer): Cardinal;
function sub_008DE824(A: Pointer): Cardinal;
implementation
function C3KeepValue(Value: Cardinal): Cardinal;
var I: Integer;
begin
  Result := Value;
  for I := 1 to 4 do
    Result := Result xor $13579BDF;
end;

// @native VA=$00553934; pattern=field_set; not an original name/prototype
procedure sub_00553934(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00E0(A)^.Value := C3KeepValue(Value);
end;

// @native VA=$0058DE50; pattern=field_set; not an original name/prototype
procedure sub_0058DE50(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00C0(A)^.Value := C3KeepValue(Value);
end;

// @native VA=$005909D4; pattern=field_set; not an original name/prototype
procedure sub_005909D4(A: Pointer; Value: Byte);
begin
  PC3Field8_00A8(A)^.Value := Value;
end;

// @native VA=$005A9D14; pattern=field_set; not an original name/prototype
procedure sub_005A9D14(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0268(A)^.Value := Value;
end;

// @native VA=$005E92F8; pattern=field_set; not an original name/prototype
procedure sub_005E92F8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0240(A)^.Value := Value;
end;

// @native VA=$00735B64; pattern=field_set; not an original name/prototype
procedure sub_00735B64(A: Pointer; Value: Byte);
begin
  PC3Field8_00F1(A)^.Value := Value;
end;

// @native VA=$00740768; pattern=field_set; not an original name/prototype
procedure sub_00740768(A: Pointer; Value: Byte);
begin
  PC3Field8_0104(A)^.Value := Value;
end;

// @native VA=$007707C8; pattern=field_set; not an original name/prototype
procedure sub_007707C8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_035C(A)^.Value := Value;
end;

// @native VA=$00771CDC; pattern=field_set; not an original name/prototype
procedure sub_00771CDC(A: Pointer; Value: Cardinal);
begin
  PC3Field32_018C(A)^.Value := Value;
end;

// @native VA=$007775DC; pattern=field_set; not an original name/prototype
procedure sub_007775DC(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00A0(A)^.Value := Value;
end;

// @native VA=$007775E4; pattern=field_set; not an original name/prototype
procedure sub_007775E4(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00A4(A)^.Value := Value;
end;

// @native VA=$007775EC; pattern=field_set; not an original name/prototype
procedure sub_007775EC(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00A8(A)^.Value := Value;
end;

// @native VA=$007A8C0C; pattern=field_set; not an original name/prototype
procedure sub_007A8C0C(A: Pointer; Value: Byte);
begin
  PC3Field8_01C8(A)^.Value := Value;
end;

// @native VA=$007BDF10; pattern=field_set; not an original name/prototype
procedure sub_007BDF10(A: Pointer; Value: Byte);
begin
  PC3Field8_0099(A)^.Value := Value;
end;

// @native VA=$00803094; pattern=field_set; not an original name/prototype
procedure sub_00803094(A: Pointer; Value: Cardinal);
begin
  PC3Field32_DBF0(A)^.Value := Value;
end;

// @native VA=$0080309C; pattern=field_set; not an original name/prototype
procedure sub_0080309C(A: Pointer; Value: Byte);
begin
  PC3Field8_DBF4(A)^.Value := Value;
end;

// @native VA=$008030E4; pattern=field_set; not an original name/prototype
procedure sub_008030E4(A: Pointer; Value: Byte);
begin
  PC3Field8_00D0(A)^.Value := Value;
end;

// @native VA=$00803148; pattern=field_set; not an original name/prototype
procedure sub_00803148(A: Pointer; Value: Byte);
begin
  PC3Field8_DBFC(A)^.Value := Value;
end;

// @native VA=$008133C8; pattern=field_set; not an original name/prototype
procedure sub_008133C8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00AC(A)^.Value := Value;
end;

// @native VA=$00822024; pattern=field_set; not an original name/prototype
procedure sub_00822024(A: Pointer; Value: Byte);
begin
  PC3Field8_0149(A)^.Value := Value;
end;

// @native VA=$008687C0; pattern=field_set; not an original name/prototype
procedure sub_008687C0(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00A8(A)^.Value := Value;
end;

// @native VA=$008687C8; pattern=field_set; not an original name/prototype
procedure sub_008687C8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_00AC(A)^.Value := Value;
end;

// @native VA=$0086BF38; pattern=field_set; not an original name/prototype
procedure sub_0086BF38(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0194(A)^.Value := Value;
end;

// @native VA=$0086BF40; pattern=field_set; not an original name/prototype
procedure sub_0086BF40(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0198(A)^.Value := Value;
end;

// @native VA=$00876C54; pattern=field_set; not an original name/prototype
procedure sub_00876C54(A: Pointer; Value: Byte);
begin
  PC3Field8_00BE(A)^.Value := Value;
end;

// @native VA=$00876C5C; pattern=field_set; not an original name/prototype
procedure sub_00876C5C(A: Pointer; Value: Byte);
begin
  PC3Field8_00BF(A)^.Value := Value;
end;

// @native VA=$00876C64; pattern=field_set; not an original name/prototype
procedure sub_00876C64(A: Pointer; Value: Byte);
begin
  PC3Field8_00BC(A)^.Value := Value;
end;

// @native VA=$00876C6C; pattern=field_set; not an original name/prototype
procedure sub_00876C6C(A: Pointer; Value: Byte);
begin
  PC3Field8_00BD(A)^.Value := Value;
end;

// @native VA=$008BCF18; pattern=field_set; not an original name/prototype
procedure sub_008BCF18(A: Pointer; Value: Byte);
begin
  PC3Field8_02F2(A)^.Value := Value;
end;

// @native VA=$008BCF20; pattern=field_set; not an original name/prototype
procedure sub_008BCF20(A: Pointer; Value: Byte);
begin
  PC3Field8_02F3(A)^.Value := Value;
end;

// @native VA=$0058EC00; pattern=field_set; not an original name/prototype
procedure sub_0058EC00(A: Pointer; Value: Word);
begin
  PC3Field16_0012(A)^.Value := Value;
end;

// @native VA=$0058EC08; pattern=field_set; not an original name/prototype
procedure sub_0058EC08(A: Pointer; Value: Word);
begin
  PC3Field16_0014(A)^.Value := Value;
end;

// @native VA=$00509210; pattern=field_set; not an original name/prototype
procedure sub_00509210(A: Pointer; Value: Byte);
begin
  PC3Field8_000C(A)^.Value := Value;
end;

// @native VA=$0050AE48; pattern=field_set; not an original name/prototype
procedure sub_0050AE48(A: Pointer; Value: Byte);
begin
  PC3Field8_0049(A)^.Value := Value;
end;

// @native VA=$00515E20; pattern=field_set; not an original name/prototype
procedure sub_00515E20(A: Pointer; Value: Byte);
begin
  PC3Field8_000C(A)^.Value := Value;
end;

// @native VA=$0051603C; pattern=field_set; not an original name/prototype
procedure sub_0051603C(A: Pointer; Value: Cardinal);
begin
  PC3Field32_000C(A)^.Value := Value;
end;

// @native VA=$0051D47C; pattern=field_set; not an original name/prototype
procedure sub_0051D47C(A: Pointer; Value: Cardinal);
begin
  PC3Field32_007C(A)^.Value := Value;
end;

// @native VA=$0051D480; pattern=field_set; not an original name/prototype
procedure sub_0051D480(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0078(A)^.Value := Value;
end;

// @native VA=$0055CE04; pattern=field_set; not an original name/prototype
procedure sub_0055CE04(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0010(A)^.Value := Value;
end;

// @native VA=$00576E30; pattern=field_set; not an original name/prototype
procedure sub_00576E30(A: Pointer; Value: Cardinal);
begin
  PC3Field32_001C(A)^.Value := Value;
end;

// @native VA=$0058B680; pattern=field_set; not an original name/prototype
procedure sub_0058B680(A: Pointer; Value: Byte);
begin
  PC3Field8_0018(A)^.Value := Value;
end;

// @native VA=$0058B684; pattern=field_set; not an original name/prototype
procedure sub_0058B684(A: Pointer; Value: Byte);
begin
  PC3Field8_0019(A)^.Value := Value;
end;

// @native VA=$0058B688; pattern=field_set; not an original name/prototype
procedure sub_0058B688(A: Pointer; Value: Byte);
begin
  PC3Field8_001A(A)^.Value := Value;
end;

// @native VA=$0058B69C; pattern=field_set; not an original name/prototype
procedure sub_0058B69C(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0020(A)^.Value := Value;
end;

// @native VA=$0058B6A0; pattern=field_set; not an original name/prototype
procedure sub_0058B6A0(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0024(A)^.Value := Value;
end;

// @native VA=$0058B6A4; pattern=field_set; not an original name/prototype
procedure sub_0058B6A4(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0028(A)^.Value := Value;
end;

// @native VA=$0058B6A8; pattern=field_set; not an original name/prototype
procedure sub_0058B6A8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_002C(A)^.Value := Value;
end;

// @native VA=$0058EBFC; pattern=field_set; not an original name/prototype
procedure sub_0058EBFC(A: Pointer; Value: Byte);
begin
  PC3Field8_0016(A)^.Value := Value;
end;

// @native VA=$0058ED04; pattern=field_set; not an original name/prototype
procedure sub_0058ED04(A: Pointer; Value: Byte);
begin
  PC3Field8_003A(A)^.Value := Value;
end;

// @native VA=$00592BB8; pattern=field_set; not an original name/prototype
procedure sub_00592BB8(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0004(A)^.Value := Value;
end;

// @native VA=$00595074; pattern=field_set; not an original name/prototype
procedure sub_00595074(A: Pointer; Value: Cardinal);
begin
  PC3Field32_006C(A)^.Value := Value;
end;

// @native VA=$00599888; pattern=field_set; not an original name/prototype
procedure sub_00599888(A: Pointer; Value: Cardinal);
begin
  PC3Field32_003C(A)^.Value := Value;
end;

// @native VA=$0059988C; pattern=field_set; not an original name/prototype
procedure sub_0059988C(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0040(A)^.Value := Value;
end;

// @native VA=$00599900; pattern=field_set; not an original name/prototype
procedure sub_00599900(A: Pointer; Value: Byte);
begin
  PC3Field8_0038(A)^.Value := Value;
end;

// @native VA=$005A68BC; pattern=field_set; not an original name/prototype
procedure sub_005A68BC(A: Pointer; Value: Byte);
begin
  PC3Field8_001C(A)^.Value := Value;
end;

// @native VA=$00705D34; pattern=field_set; not an original name/prototype
procedure sub_00705D34(A: Pointer; Value: Cardinal);
begin
  PC3Field32_004C(A)^.Value := Value;
end;

// @native VA=$0073E6C0; pattern=field_set; not an original name/prototype
procedure sub_0073E6C0(A: Pointer; Value: Byte);
begin
  PC3Field8_000C(A)^.Value := Value;
end;

// @native VA=$0078E444; pattern=field_set; not an original name/prototype
procedure sub_0078E444(A: Pointer; Value: Byte);
begin
  PC3Field8_001C(A)^.Value := Value;
end;

// @native VA=$007B1F54; pattern=field_set; not an original name/prototype
procedure sub_007B1F54(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0034(A)^.Value := Value;
end;

// @native VA=$007B5430; pattern=field_set; not an original name/prototype
procedure sub_007B5430(A: Pointer; Value: Byte);
begin
  PC3Field8_0061(A)^.Value := Value;
end;

// @native VA=$0080C9E4; pattern=field_set; not an original name/prototype
procedure sub_0080C9E4(A: Pointer; Value: Cardinal);
begin
  PC3Field32_000C(A)^.Value := Value;
end;

// @native VA=$00860F78; pattern=field_set; not an original name/prototype
procedure sub_00860F78(A: Pointer; Value: Byte);
begin
  PC3Field8_003C(A)^.Value := Value;
end;

// @native VA=$0086479C; pattern=field_set; not an original name/prototype
procedure sub_0086479C(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0004(A)^.Value := Value;
end;

// @native VA=$0086FD30; pattern=field_set; not an original name/prototype
procedure sub_0086FD30(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0040(A)^.Value := Value;
end;

// @native VA=$008BCFAC; pattern=field_set; not an original name/prototype
procedure sub_008BCFAC(A: Pointer; Value: Cardinal);
begin
  PC3Field32_0008(A)^.Value := Value;
end;

// @native VA=$008BFCB4; pattern=field_set; not an original name/prototype
procedure sub_008BFCB4(A: Pointer; Value: Byte);
begin
  PC3Field8_0069(A)^.Value := Value;
end;

// @native VA=$008DE828; pattern=field_set; not an original name/prototype
procedure sub_008DE828(A: Pointer; Value: Cardinal);
begin
  PC3Field32_001C(A)^.Value := Value;
end;

// @native VA=$008E71C8; pattern=field_set; not an original name/prototype
procedure sub_008E71C8(A: Pointer; Value: Byte);
begin
  PC3Field8_0048(A)^.Value := Value;
end;

// @native VA=$008E71E4; pattern=field_set; not an original name/prototype
procedure sub_008E71E4(A: Pointer; Value: Byte);
begin
  PC3Field8_0040(A)^.Value := Value;
end;

// @native VA=$004CEE64; pattern=field_get; not an original name/prototype
function sub_004CEE64(A: Pointer): Byte;
begin
  Result := PC3Field8_00B8(A)^.Value;
end;

// @native VA=$004D1860; pattern=field_get; not an original name/prototype
function sub_004D1860(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0108(A)^.Value;
end;

// @native VA=$004D1868; pattern=field_get; not an original name/prototype
function sub_004D1868(A: Pointer): Cardinal;
begin
  Result := PC3Field32_010C(A)^.Value;
end;

// @native VA=$00509C98; pattern=field_get; not an original name/prototype
function sub_00509C98(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00D4(A)^.Value;
end;

// @native VA=$0055392C; pattern=field_get; not an original name/prototype
function sub_0055392C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00E0(A)^.Value;
end;

// @native VA=$0056DD68; pattern=field_get; not an original name/prototype
function sub_0056DD68(A: Pointer): Byte;
begin
  Result := PC3Field8_0085(A)^.Value;
end;

// @native VA=$0057145C; pattern=field_get; not an original name/prototype
function sub_0057145C(A: Pointer): Byte;
begin
  Result := PC3Field8_0087(A)^.Value;
end;

// @native VA=$00571464; pattern=field_get; not an original name/prototype
function sub_00571464(A: Pointer): Byte;
begin
  Result := PC3Field8_0085(A)^.Value;
end;

// @native VA=$0057146C; pattern=field_get; not an original name/prototype
function sub_0057146C(A: Pointer): Byte;
begin
  Result := PC3Field8_0086(A)^.Value;
end;

// @native VA=$00571474; pattern=field_get; not an original name/prototype
function sub_00571474(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0088(A)^.Value;
end;

// @native VA=$0057C9EC; pattern=field_get; not an original name/prototype
function sub_0057C9EC(A: Pointer): Byte;
begin
  Result := PC3Field8_00B9(A)^.Value;
end;

// @native VA=$0057D3A8; pattern=field_get; not an original name/prototype
function sub_0057D3A8(A: Pointer): Byte;
begin
  Result := PC3Field8_00B8(A)^.Value;
end;

// @native VA=$005E600C; pattern=field_get; not an original name/prototype
function sub_005E600C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0208(A)^.Value;
end;

// @native VA=$005EA0C4; pattern=field_get; not an original name/prototype
function sub_005EA0C4(A: Pointer): Byte;
begin
  Result := PC3Field8_0219(A)^.Value;
end;

// @native VA=$007047AC; pattern=field_get; not an original name/prototype
function sub_007047AC(A: Pointer): Byte;
begin
  Result := PC3Field8_0298(A)^.Value;
end;

// @native VA=$0074148C; pattern=field_get; not an original name/prototype
function sub_0074148C(A: Pointer): Byte;
begin
  Result := PC3Field8_0090(A)^.Value;
end;

// @native VA=$00742094; pattern=field_get; not an original name/prototype
function sub_00742094(A: Pointer): Byte;
begin
  Result := PC3Field8_00D4(A)^.Value;
end;

// @native VA=$00771CE4; pattern=field_get; not an original name/prototype
function sub_00771CE4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_018C(A)^.Value;
end;

// @native VA=$0081EA70; pattern=field_get; not an original name/prototype
function sub_0081EA70(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00B4(A)^.Value;
end;

// @native VA=$00834564; pattern=field_get; not an original name/prototype
function sub_00834564(A: Pointer): Cardinal;
begin
  Result := PC3Field32_00A0(A)^.Value;
end;

// @native VA=$008345BC; pattern=field_get; not an original name/prototype
function sub_008345BC(A: Pointer): Byte;
begin
  Result := PC3Field8_00A4(A)^.Value;
end;

// @native VA=$00834614; pattern=field_get; not an original name/prototype
function sub_00834614(A: Pointer): Byte;
begin
  Result := PC3Field8_00A5(A)^.Value;
end;

// @native VA=$0083466C; pattern=field_get; not an original name/prototype
function sub_0083466C(A: Pointer): Byte;
begin
  Result := PC3Field8_00A6(A)^.Value;
end;

// @native VA=$0088F9F4; pattern=field_get; not an original name/prototype
function sub_0088F9F4(A: Pointer): Byte;
begin
  Result := PC3Field8_00B8(A)^.Value;
end;

// @native VA=$008BB7CC; pattern=field_get; not an original name/prototype
function sub_008BB7CC(A: Pointer): Byte;
begin
  Result := PC3Field8_0264(A)^.Value;
end;

// @native VA=$008BFCA4; pattern=field_get; not an original name/prototype
function sub_008BFCA4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0E88(A)^.Value;
end;

// @native VA=$008C0AB0; pattern=field_get; not an original name/prototype
function sub_008C0AB0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0250(A)^.Value;
end;

// @native VA=$008DE714; pattern=field_get; not an original name/prototype
function sub_008DE714(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0298(A)^.Value;
end;

// @native VA=$008BFCAC; pattern=field_get; not an original name/prototype
function sub_008BFCAC(A: Pointer): Cardinal;
begin
  Result := PC3Field8_0069(A)^.Value;
end;

// @native VA=$004C3D9C; pattern=field_get; not an original name/prototype
function sub_004C3D9C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$004CACA0; pattern=field_get; not an original name/prototype
function sub_004CACA0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0058(A)^.Value;
end;

// @native VA=$004CC3B0; pattern=field_get; not an original name/prototype
function sub_004CC3B0(A: Pointer): Byte;
begin
  Result := PC3Field8_0064(A)^.Value;
end;

// @native VA=$004EA3FC; pattern=field_get; not an original name/prototype
function sub_004EA3FC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_002C(A)^.Value;
end;

// @native VA=$004EA41C; pattern=field_get; not an original name/prototype
function sub_004EA41C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0030(A)^.Value;
end;

// @native VA=$004EE5EC; pattern=field_get; not an original name/prototype
function sub_004EE5EC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$004EE804; pattern=field_get; not an original name/prototype
function sub_004EE804(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$004F2210; pattern=field_get; not an original name/prototype
function sub_004F2210(A: Pointer): Cardinal;
begin
  Result := PC3Field32_002C(A)^.Value;
end;

// @native VA=$004F2230; pattern=field_get; not an original name/prototype
function sub_004F2230(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0030(A)^.Value;
end;

// @native VA=$004F2C14; pattern=field_get; not an original name/prototype
function sub_004F2C14(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$004F2C28; pattern=field_get; not an original name/prototype
function sub_004F2C28(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$0051311C; pattern=field_get; not an original name/prototype
function sub_0051311C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$005134B8; pattern=field_get; not an original name/prototype
function sub_005134B8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0028(A)^.Value;
end;

// @native VA=$00514CDC; pattern=field_get; not an original name/prototype
function sub_00514CDC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$00516980; pattern=field_get; not an original name/prototype
function sub_00516980(A: Pointer): Byte;
begin
  Result := PC3Field8_0014(A)^.Value;
end;

// @native VA=$0051D3F8; pattern=field_get; not an original name/prototype
function sub_0051D3F8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0070(A)^.Value;
end;

// @native VA=$00556034; pattern=field_get; not an original name/prototype
function sub_00556034(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0028(A)^.Value;
end;

// @native VA=$00571FAC; pattern=field_get; not an original name/prototype
function sub_00571FAC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0020(A)^.Value;
end;

// @native VA=$00572B74; pattern=field_get; not an original name/prototype
function sub_00572B74(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$00573AD8; pattern=field_get; not an original name/prototype
function sub_00573AD8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0010(A)^.Value;
end;

// @native VA=$00573DD8; pattern=field_get; not an original name/prototype
function sub_00573DD8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(A)^.Value;
end;

// @native VA=$005794B8; pattern=field_get; not an original name/prototype
function sub_005794B8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_004C(A)^.Value;
end;

// @native VA=$0057C5A4; pattern=field_get; not an original name/prototype
function sub_0057C5A4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0048(A)^.Value;
end;

// @native VA=$0057C964; pattern=field_get; not an original name/prototype
function sub_0057C964(A: Pointer): Byte;
begin
  Result := PC3Field8_003C(A)^.Value;
end;

// @native VA=$0057C998; pattern=field_get; not an original name/prototype
function sub_0057C998(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0040(A)^.Value;
end;

// @native VA=$00593D44; pattern=field_get; not an original name/prototype
function sub_00593D44(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0030(A)^.Value;
end;

// @native VA=$00593D48; pattern=field_get; not an original name/prototype
function sub_00593D48(A: Pointer): Cardinal;
begin
  Result := PC3Field32_002C(A)^.Value;
end;

// @native VA=$00597E0C; pattern=field_get; not an original name/prototype
function sub_00597E0C(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(A)^.Value;
end;

// @native VA=$00597F88; pattern=field_get; not an original name/prototype
function sub_00597F88(A: Pointer): Byte;
begin
  Result := PC3Field8_0010(A)^.Value;
end;

// @native VA=$005A5784; pattern=field_get; not an original name/prototype
function sub_005A5784(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$005B06A8; pattern=field_get; not an original name/prototype
function sub_005B06A8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$00604B30; pattern=field_get; not an original name/prototype
function sub_00604B30(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$00605908; pattern=field_get; not an original name/prototype
function sub_00605908(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$006D5A90; pattern=field_get; not an original name/prototype
function sub_006D5A90(A: Pointer): Byte;
begin
  Result := PC3Field8_0010(A)^.Value;
end;

// @native VA=$006ECC0C; pattern=field_get; not an original name/prototype
function sub_006ECC0C(A: Pointer): Byte;
begin
  Result := PC3Field8_0007(A)^.Value;
end;

// @native VA=$007101EC; pattern=field_get; not an original name/prototype
function sub_007101EC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0058(A)^.Value;
end;

// @native VA=$00736B08; pattern=field_get; not an original name/prototype
function sub_00736B08(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0020(A)^.Value;
end;

// @native VA=$0073EA68; pattern=field_get; not an original name/prototype
function sub_0073EA68(A: Pointer): Byte;
begin
  Result := PC3Field8_0050(A)^.Value;
end;

// @native VA=$007413D0; pattern=field_get; not an original name/prototype
function sub_007413D0(A: Pointer): Byte;
begin
  Result := PC3Field8_004C(A)^.Value;
end;

// @native VA=$007604F8; pattern=field_get; not an original name/prototype
function sub_007604F8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(A)^.Value;
end;

// @native VA=$0083E724; pattern=field_get; not an original name/prototype
function sub_0083E724(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0014(A)^.Value;
end;

// @native VA=$00849430; pattern=field_get; not an original name/prototype
function sub_00849430(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$008647A0; pattern=field_get; not an original name/prototype
function sub_008647A0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$00871334; pattern=field_get; not an original name/prototype
function sub_00871334(A: Pointer): Byte;
begin
  Result := PC3Field8_0018(A)^.Value;
end;

// @native VA=$00890818; pattern=field_get; not an original name/prototype
function sub_00890818(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0004(A)^.Value;
end;

// @native VA=$0089C6FC; pattern=field_get; not an original name/prototype
function sub_0089C6FC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$0089C720; pattern=field_get; not an original name/prototype
function sub_0089C720(A: Pointer): Cardinal;
begin
  Result := PC3Field32_000C(A)^.Value;
end;

// @native VA=$008A0FFC; pattern=field_get; not an original name/prototype
function sub_008A0FFC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$008A5EDC; pattern=field_get; not an original name/prototype
function sub_008A5EDC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$008A5EE0; pattern=field_get; not an original name/prototype
function sub_008A5EE0(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0014(A)^.Value;
end;

// @native VA=$008A7EAC; pattern=field_get; not an original name/prototype
function sub_008A7EAC(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0018(A)^.Value;
end;

// @native VA=$008AC1C8; pattern=field_get; not an original name/prototype
function sub_008AC1C8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0068(A)^.Value;
end;

// @native VA=$008D61D4; pattern=field_get; not an original name/prototype
function sub_008D61D4(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0028(A)^.Value;
end;

// @native VA=$008D61D8; pattern=field_get; not an original name/prototype
function sub_008D61D8(A: Pointer): Cardinal;
begin
  Result := PC3Field32_0024(A)^.Value;
end;

// @native VA=$008DE824; pattern=field_get; not an original name/prototype
function sub_008DE824(A: Pointer): Cardinal;
begin
  Result := PC3Field32_001C(A)^.Value;
end;
end.

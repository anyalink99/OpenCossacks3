unit C3NativePrimitives;
interface
type
  C3PU8 = ^Byte;
  C3PU16 = ^Word;
  C3PU32 = ^Cardinal;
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
procedure sub_008030E4(A: Pointer; Value: Byte);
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
function sub_007D94A0(A: Cardinal): Cardinal;
function sub_007D94A4(A: Cardinal): Cardinal;
function sub_00890CCC(A: Cardinal): Cardinal;
function sub_00891328(A: Cardinal): Cardinal;
function sub_0089132C(A: Cardinal): Cardinal;
function sub_0089AF7C(A: Cardinal): Cardinal;
function sub_0081EA4C: Cardinal;
function sub_0081EA68: Cardinal;
function sub_00855FD8: Cardinal;
function sub_0088D1C0: Cardinal;
function sub_007D1E28: Cardinal;
function sub_007F1EEC: Cardinal;
function sub_007F9FCC: Cardinal;
function sub_0080A2E4: Cardinal;
function sub_0080CF1C: Cardinal;
function sub_0081868C: Cardinal;
function sub_008283AC: Byte;
function sub_008469A4: Byte;
function sub_00851344: Cardinal;
function sub_0085199C: Cardinal;
function sub_00864890: Cardinal;
function sub_00864894: Cardinal;
function sub_00864898: Cardinal;
function sub_0086AC38: Cardinal;
function sub_0089BB48: Byte;
function sub_0089CC78: Cardinal;
function sub_008A27F0: Cardinal;
function sub_008A2AAC: Cardinal;
function sub_008A2AD4: Byte;
function sub_008A2AD8: Cardinal;
function sub_008D7434: Cardinal;
function sub_008DE770: Byte;
function sub_008DE774: Cardinal;
procedure sub_007CA720;
procedure sub_007ED6C4;
procedure sub_007F00D8;
procedure sub_007F9024;
procedure sub_007FFEB8;
procedure sub_008033D0;
procedure sub_00850668;
procedure sub_00851340;
procedure sub_00869254;
procedure sub_00869258;
procedure sub_0086925C;
procedure sub_00869260;
procedure sub_00869E9C;
procedure sub_0086BF88;
procedure sub_00884890;
procedure sub_008848E4;
procedure sub_00890850;
procedure sub_00891324;
procedure sub_0089CC7C;
procedure sub_0089E554;
procedure sub_008A2AF8;
procedure sub_008A2B40;
procedure sub_008A56F4;
procedure sub_008B28D8;
procedure sub_008C8150;
procedure sub_008D1C6C;
procedure sub_008D7974;
procedure sub_008D7B90;
procedure sub_008D7D04;
procedure sub_008E7058;
implementation
// @native VA=$00553934; pattern=field_set; not an original name/prototype
procedure sub_00553934(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $E0)^ := Value;
end;

// @native VA=$0058DE50; pattern=field_set; not an original name/prototype
procedure sub_0058DE50(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $C0)^ := Value;
end;

// @native VA=$005909D4; pattern=field_set; not an original name/prototype
procedure sub_005909D4(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $A8)^ := Value;
end;

// @native VA=$005A9D14; pattern=field_set; not an original name/prototype
procedure sub_005A9D14(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $268)^ := Value;
end;

// @native VA=$005E92F8; pattern=field_set; not an original name/prototype
procedure sub_005E92F8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $240)^ := Value;
end;

// @native VA=$00735B64; pattern=field_set; not an original name/prototype
procedure sub_00735B64(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $F1)^ := Value;
end;

// @native VA=$00740768; pattern=field_set; not an original name/prototype
procedure sub_00740768(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $104)^ := Value;
end;

// @native VA=$007707C8; pattern=field_set; not an original name/prototype
procedure sub_007707C8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $35C)^ := Value;
end;

// @native VA=$00771CDC; pattern=field_set; not an original name/prototype
procedure sub_00771CDC(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $18C)^ := Value;
end;

// @native VA=$007775DC; pattern=field_set; not an original name/prototype
procedure sub_007775DC(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $A0)^ := Value;
end;

// @native VA=$007775E4; pattern=field_set; not an original name/prototype
procedure sub_007775E4(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $A4)^ := Value;
end;

// @native VA=$007775EC; pattern=field_set; not an original name/prototype
procedure sub_007775EC(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $A8)^ := Value;
end;

// @native VA=$007A8C0C; pattern=field_set; not an original name/prototype
procedure sub_007A8C0C(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C8)^ := Value;
end;

// @native VA=$007BDF10; pattern=field_set; not an original name/prototype
procedure sub_007BDF10(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $99)^ := Value;
end;

// @native VA=$008030E4; pattern=field_set; not an original name/prototype
procedure sub_008030E4(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $D0)^ := Value;
end;

// @native VA=$008133C8; pattern=field_set; not an original name/prototype
procedure sub_008133C8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $AC)^ := Value;
end;

// @native VA=$00822024; pattern=field_set; not an original name/prototype
procedure sub_00822024(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $149)^ := Value;
end;

// @native VA=$008687C0; pattern=field_set; not an original name/prototype
procedure sub_008687C0(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $A8)^ := Value;
end;

// @native VA=$008687C8; pattern=field_set; not an original name/prototype
procedure sub_008687C8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $AC)^ := Value;
end;

// @native VA=$0086BF38; pattern=field_set; not an original name/prototype
procedure sub_0086BF38(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $194)^ := Value;
end;

// @native VA=$0086BF40; pattern=field_set; not an original name/prototype
procedure sub_0086BF40(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $198)^ := Value;
end;

// @native VA=$00876C54; pattern=field_set; not an original name/prototype
procedure sub_00876C54(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $BE)^ := Value;
end;

// @native VA=$00876C5C; pattern=field_set; not an original name/prototype
procedure sub_00876C5C(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $BF)^ := Value;
end;

// @native VA=$00876C64; pattern=field_set; not an original name/prototype
procedure sub_00876C64(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $BC)^ := Value;
end;

// @native VA=$00876C6C; pattern=field_set; not an original name/prototype
procedure sub_00876C6C(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $BD)^ := Value;
end;

// @native VA=$008BCF18; pattern=field_set; not an original name/prototype
procedure sub_008BCF18(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $2F2)^ := Value;
end;

// @native VA=$008BCF20; pattern=field_set; not an original name/prototype
procedure sub_008BCF20(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $2F3)^ := Value;
end;

// @native VA=$0058EC00; pattern=field_set; not an original name/prototype
procedure sub_0058EC00(A: Pointer; Value: Word);
begin
  C3PU16(Cardinal(A) + $12)^ := Value;
end;

// @native VA=$0058EC08; pattern=field_set; not an original name/prototype
procedure sub_0058EC08(A: Pointer; Value: Word);
begin
  C3PU16(Cardinal(A) + $14)^ := Value;
end;

// @native VA=$00509210; pattern=field_set; not an original name/prototype
procedure sub_00509210(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$0050AE48; pattern=field_set; not an original name/prototype
procedure sub_0050AE48(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $49)^ := Value;
end;

// @native VA=$00515E20; pattern=field_set; not an original name/prototype
procedure sub_00515E20(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$0051603C; pattern=field_set; not an original name/prototype
procedure sub_0051603C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$0051D47C; pattern=field_set; not an original name/prototype
procedure sub_0051D47C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $7C)^ := Value;
end;

// @native VA=$0051D480; pattern=field_set; not an original name/prototype
procedure sub_0051D480(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $78)^ := Value;
end;

// @native VA=$0055CE04; pattern=field_set; not an original name/prototype
procedure sub_0055CE04(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $10)^ := Value;
end;

// @native VA=$00576E30; pattern=field_set; not an original name/prototype
procedure sub_00576E30(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$0058B680; pattern=field_set; not an original name/prototype
procedure sub_0058B680(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $18)^ := Value;
end;

// @native VA=$0058B684; pattern=field_set; not an original name/prototype
procedure sub_0058B684(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $19)^ := Value;
end;

// @native VA=$0058B688; pattern=field_set; not an original name/prototype
procedure sub_0058B688(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1A)^ := Value;
end;

// @native VA=$0058B69C; pattern=field_set; not an original name/prototype
procedure sub_0058B69C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $20)^ := Value;
end;

// @native VA=$0058B6A0; pattern=field_set; not an original name/prototype
procedure sub_0058B6A0(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $24)^ := Value;
end;

// @native VA=$0058B6A4; pattern=field_set; not an original name/prototype
procedure sub_0058B6A4(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $28)^ := Value;
end;

// @native VA=$0058B6A8; pattern=field_set; not an original name/prototype
procedure sub_0058B6A8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $2C)^ := Value;
end;

// @native VA=$0058EBFC; pattern=field_set; not an original name/prototype
procedure sub_0058EBFC(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $16)^ := Value;
end;

// @native VA=$0058ED04; pattern=field_set; not an original name/prototype
procedure sub_0058ED04(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $3A)^ := Value;
end;

// @native VA=$00592BB8; pattern=field_set; not an original name/prototype
procedure sub_00592BB8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $4)^ := Value;
end;

// @native VA=$00595074; pattern=field_set; not an original name/prototype
procedure sub_00595074(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $6C)^ := Value;
end;

// @native VA=$00599888; pattern=field_set; not an original name/prototype
procedure sub_00599888(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $3C)^ := Value;
end;

// @native VA=$0059988C; pattern=field_set; not an original name/prototype
procedure sub_0059988C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $40)^ := Value;
end;

// @native VA=$00599900; pattern=field_set; not an original name/prototype
procedure sub_00599900(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $38)^ := Value;
end;

// @native VA=$005A68BC; pattern=field_set; not an original name/prototype
procedure sub_005A68BC(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$00705D34; pattern=field_set; not an original name/prototype
procedure sub_00705D34(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $4C)^ := Value;
end;

// @native VA=$0073E6C0; pattern=field_set; not an original name/prototype
procedure sub_0073E6C0(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$0078E444; pattern=field_set; not an original name/prototype
procedure sub_0078E444(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$007B1F54; pattern=field_set; not an original name/prototype
procedure sub_007B1F54(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $34)^ := Value;
end;

// @native VA=$007B5430; pattern=field_set; not an original name/prototype
procedure sub_007B5430(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $61)^ := Value;
end;

// @native VA=$0080C9E4; pattern=field_set; not an original name/prototype
procedure sub_0080C9E4(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$00860F78; pattern=field_set; not an original name/prototype
procedure sub_00860F78(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $3C)^ := Value;
end;

// @native VA=$0086479C; pattern=field_set; not an original name/prototype
procedure sub_0086479C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $4)^ := Value;
end;

// @native VA=$0086FD30; pattern=field_set; not an original name/prototype
procedure sub_0086FD30(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $40)^ := Value;
end;

// @native VA=$008BCFAC; pattern=field_set; not an original name/prototype
procedure sub_008BCFAC(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $8)^ := Value;
end;

// @native VA=$008BFCB4; pattern=field_set; not an original name/prototype
procedure sub_008BFCB4(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $69)^ := Value;
end;

// @native VA=$008DE828; pattern=field_set; not an original name/prototype
procedure sub_008DE828(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$008E71C8; pattern=field_set; not an original name/prototype
procedure sub_008E71C8(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $48)^ := Value;
end;

// @native VA=$008E71E4; pattern=field_set; not an original name/prototype
procedure sub_008E71E4(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $40)^ := Value;
end;

// @native VA=$004CEE64; pattern=field_get; not an original name/prototype
function sub_004CEE64(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $B8)^;
end;

// @native VA=$004D1860; pattern=field_get; not an original name/prototype
function sub_004D1860(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $108)^;
end;

// @native VA=$004D1868; pattern=field_get; not an original name/prototype
function sub_004D1868(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $10C)^;
end;

// @native VA=$00509C98; pattern=field_get; not an original name/prototype
function sub_00509C98(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $D4)^;
end;

// @native VA=$0055392C; pattern=field_get; not an original name/prototype
function sub_0055392C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $E0)^;
end;

// @native VA=$0056DD68; pattern=field_get; not an original name/prototype
function sub_0056DD68(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $85)^;
end;

// @native VA=$0057145C; pattern=field_get; not an original name/prototype
function sub_0057145C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $87)^;
end;

// @native VA=$00571464; pattern=field_get; not an original name/prototype
function sub_00571464(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $85)^;
end;

// @native VA=$0057146C; pattern=field_get; not an original name/prototype
function sub_0057146C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $86)^;
end;

// @native VA=$00571474; pattern=field_get; not an original name/prototype
function sub_00571474(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $88)^;
end;

// @native VA=$0057C9EC; pattern=field_get; not an original name/prototype
function sub_0057C9EC(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $B9)^;
end;

// @native VA=$0057D3A8; pattern=field_get; not an original name/prototype
function sub_0057D3A8(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $B8)^;
end;

// @native VA=$005E600C; pattern=field_get; not an original name/prototype
function sub_005E600C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $208)^;
end;

// @native VA=$005EA0C4; pattern=field_get; not an original name/prototype
function sub_005EA0C4(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $219)^;
end;

// @native VA=$007047AC; pattern=field_get; not an original name/prototype
function sub_007047AC(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $298)^;
end;

// @native VA=$0074148C; pattern=field_get; not an original name/prototype
function sub_0074148C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $90)^;
end;

// @native VA=$00742094; pattern=field_get; not an original name/prototype
function sub_00742094(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $D4)^;
end;

// @native VA=$00771CE4; pattern=field_get; not an original name/prototype
function sub_00771CE4(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18C)^;
end;

// @native VA=$0081EA70; pattern=field_get; not an original name/prototype
function sub_0081EA70(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $B4)^;
end;

// @native VA=$00834564; pattern=field_get; not an original name/prototype
function sub_00834564(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $A0)^;
end;

// @native VA=$008345BC; pattern=field_get; not an original name/prototype
function sub_008345BC(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $A4)^;
end;

// @native VA=$00834614; pattern=field_get; not an original name/prototype
function sub_00834614(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $A5)^;
end;

// @native VA=$0083466C; pattern=field_get; not an original name/prototype
function sub_0083466C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $A6)^;
end;

// @native VA=$0088F9F4; pattern=field_get; not an original name/prototype
function sub_0088F9F4(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $B8)^;
end;

// @native VA=$008BB7CC; pattern=field_get; not an original name/prototype
function sub_008BB7CC(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $264)^;
end;

// @native VA=$008BFCA4; pattern=field_get; not an original name/prototype
function sub_008BFCA4(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $E88)^;
end;

// @native VA=$008C0AB0; pattern=field_get; not an original name/prototype
function sub_008C0AB0(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $250)^;
end;

// @native VA=$008DE714; pattern=field_get; not an original name/prototype
function sub_008DE714(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $298)^;
end;

// @native VA=$008BFCAC; pattern=field_get; not an original name/prototype
function sub_008BFCAC(A: Pointer): Cardinal;
begin
  Result := C3PU8(Cardinal(A) + $69)^;
end;

// @native VA=$004C3D9C; pattern=field_get; not an original name/prototype
function sub_004C3D9C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$004CACA0; pattern=field_get; not an original name/prototype
function sub_004CACA0(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $58)^;
end;

// @native VA=$004CC3B0; pattern=field_get; not an original name/prototype
function sub_004CC3B0(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $64)^;
end;

// @native VA=$004EA3FC; pattern=field_get; not an original name/prototype
function sub_004EA3FC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $2C)^;
end;

// @native VA=$004EA41C; pattern=field_get; not an original name/prototype
function sub_004EA41C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $30)^;
end;

// @native VA=$004EE5EC; pattern=field_get; not an original name/prototype
function sub_004EE5EC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$004EE804; pattern=field_get; not an original name/prototype
function sub_004EE804(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$004F2210; pattern=field_get; not an original name/prototype
function sub_004F2210(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $2C)^;
end;

// @native VA=$004F2230; pattern=field_get; not an original name/prototype
function sub_004F2230(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $30)^;
end;

// @native VA=$004F2C14; pattern=field_get; not an original name/prototype
function sub_004F2C14(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$004F2C28; pattern=field_get; not an original name/prototype
function sub_004F2C28(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$0051311C; pattern=field_get; not an original name/prototype
function sub_0051311C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$005134B8; pattern=field_get; not an original name/prototype
function sub_005134B8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $28)^;
end;

// @native VA=$00514CDC; pattern=field_get; not an original name/prototype
function sub_00514CDC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$00516980; pattern=field_get; not an original name/prototype
function sub_00516980(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $14)^;
end;

// @native VA=$0051D3F8; pattern=field_get; not an original name/prototype
function sub_0051D3F8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $70)^;
end;

// @native VA=$00556034; pattern=field_get; not an original name/prototype
function sub_00556034(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $28)^;
end;

// @native VA=$00571FAC; pattern=field_get; not an original name/prototype
function sub_00571FAC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $20)^;
end;

// @native VA=$00572B74; pattern=field_get; not an original name/prototype
function sub_00572B74(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$00573AD8; pattern=field_get; not an original name/prototype
function sub_00573AD8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $10)^;
end;

// @native VA=$00573DD8; pattern=field_get; not an original name/prototype
function sub_00573DD8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $1C)^;
end;

// @native VA=$005794B8; pattern=field_get; not an original name/prototype
function sub_005794B8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4C)^;
end;

// @native VA=$0057C5A4; pattern=field_get; not an original name/prototype
function sub_0057C5A4(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $48)^;
end;

// @native VA=$0057C964; pattern=field_get; not an original name/prototype
function sub_0057C964(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $3C)^;
end;

// @native VA=$0057C998; pattern=field_get; not an original name/prototype
function sub_0057C998(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $40)^;
end;

// @native VA=$00593D44; pattern=field_get; not an original name/prototype
function sub_00593D44(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $30)^;
end;

// @native VA=$00593D48; pattern=field_get; not an original name/prototype
function sub_00593D48(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $2C)^;
end;

// @native VA=$00597E0C; pattern=field_get; not an original name/prototype
function sub_00597E0C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $1C)^;
end;

// @native VA=$00597F88; pattern=field_get; not an original name/prototype
function sub_00597F88(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $10)^;
end;

// @native VA=$005A5784; pattern=field_get; not an original name/prototype
function sub_005A5784(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$005B06A8; pattern=field_get; not an original name/prototype
function sub_005B06A8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$00604B30; pattern=field_get; not an original name/prototype
function sub_00604B30(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$00605908; pattern=field_get; not an original name/prototype
function sub_00605908(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$006D5A90; pattern=field_get; not an original name/prototype
function sub_006D5A90(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $10)^;
end;

// @native VA=$006ECC0C; pattern=field_get; not an original name/prototype
function sub_006ECC0C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $7)^;
end;

// @native VA=$007101EC; pattern=field_get; not an original name/prototype
function sub_007101EC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $58)^;
end;

// @native VA=$00736B08; pattern=field_get; not an original name/prototype
function sub_00736B08(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $20)^;
end;

// @native VA=$0073EA68; pattern=field_get; not an original name/prototype
function sub_0073EA68(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $50)^;
end;

// @native VA=$007413D0; pattern=field_get; not an original name/prototype
function sub_007413D0(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $4C)^;
end;

// @native VA=$007604F8; pattern=field_get; not an original name/prototype
function sub_007604F8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $1C)^;
end;

// @native VA=$0083E724; pattern=field_get; not an original name/prototype
function sub_0083E724(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $14)^;
end;

// @native VA=$00849430; pattern=field_get; not an original name/prototype
function sub_00849430(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$008647A0; pattern=field_get; not an original name/prototype
function sub_008647A0(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$00871334; pattern=field_get; not an original name/prototype
function sub_00871334(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $18)^;
end;

// @native VA=$00890818; pattern=field_get; not an original name/prototype
function sub_00890818(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$0089C6FC; pattern=field_get; not an original name/prototype
function sub_0089C6FC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$0089C720; pattern=field_get; not an original name/prototype
function sub_0089C720(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $C)^;
end;

// @native VA=$008A0FFC; pattern=field_get; not an original name/prototype
function sub_008A0FFC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$008A5EDC; pattern=field_get; not an original name/prototype
function sub_008A5EDC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$008A5EE0; pattern=field_get; not an original name/prototype
function sub_008A5EE0(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $14)^;
end;

// @native VA=$008A7EAC; pattern=field_get; not an original name/prototype
function sub_008A7EAC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$008AC1C8; pattern=field_get; not an original name/prototype
function sub_008AC1C8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $68)^;
end;

// @native VA=$008D61D4; pattern=field_get; not an original name/prototype
function sub_008D61D4(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $28)^;
end;

// @native VA=$008D61D8; pattern=field_get; not an original name/prototype
function sub_008D61D8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $24)^;
end;

// @native VA=$008DE824; pattern=field_get; not an original name/prototype
function sub_008DE824(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $1C)^;
end;

// @native VA=$007D94A0; pattern=scalar_arithmetic; not an original name/prototype
function sub_007D94A0(A: Cardinal): Cardinal;
begin
  Result := A + $10;
end;

// @native VA=$007D94A4; pattern=scalar_arithmetic; not an original name/prototype
function sub_007D94A4(A: Cardinal): Cardinal;
begin
  Result := A + $20;
end;

// @native VA=$00890CCC; pattern=scalar_arithmetic; not an original name/prototype
function sub_00890CCC(A: Cardinal): Cardinal;
begin
  Result := A + $1C;
end;

// @native VA=$00891328; pattern=scalar_arithmetic; not an original name/prototype
function sub_00891328(A: Cardinal): Cardinal;
begin
  Result := A shr $8;
end;

// @native VA=$0089132C; pattern=scalar_arithmetic; not an original name/prototype
function sub_0089132C(A: Cardinal): Cardinal;
begin
  Result := A shr $10;
end;

// @native VA=$0089AF7C; pattern=unary; not an original name/prototype
function sub_0089AF7C(A: Cardinal): Cardinal;
begin
  Result := A + 1;
end;

// @native VA=$0081EA4C; pattern=constant; not an original name/prototype
function sub_0081EA4C: Cardinal;
begin
  Result := $3;
end;

// @native VA=$0081EA68; pattern=constant; not an original name/prototype
function sub_0081EA68: Cardinal;
begin
  Result := $DE1;
end;

// @native VA=$00855FD8; pattern=constant; not an original name/prototype
function sub_00855FD8: Cardinal;
begin
  Result := $DE1;
end;

// @native VA=$0088D1C0; pattern=constant; not an original name/prototype
function sub_0088D1C0: Cardinal;
begin
  Result := $DE1;
end;

// @native VA=$007D1E28; pattern=constant; not an original name/prototype
function sub_007D1E28: Cardinal;
begin
  Result := 0;
end;

// @native VA=$007F1EEC; pattern=constant; not an original name/prototype
function sub_007F1EEC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$007F9FCC; pattern=constant; not an original name/prototype
function sub_007F9FCC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0080A2E4; pattern=constant; not an original name/prototype
function sub_0080A2E4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0080CF1C; pattern=constant; not an original name/prototype
function sub_0080CF1C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0081868C; pattern=constant; not an original name/prototype
function sub_0081868C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008283AC; pattern=constant; not an original name/prototype
function sub_008283AC: Byte;
begin
  Result := $1;
end;

// @native VA=$008469A4; pattern=constant; not an original name/prototype
function sub_008469A4: Byte;
begin
  Result := $1;
end;

// @native VA=$00851344; pattern=constant; not an original name/prototype
function sub_00851344: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0085199C; pattern=constant; not an original name/prototype
function sub_0085199C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00864890; pattern=constant; not an original name/prototype
function sub_00864890: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00864894; pattern=constant; not an original name/prototype
function sub_00864894: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00864898; pattern=constant; not an original name/prototype
function sub_00864898: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0086AC38; pattern=constant; not an original name/prototype
function sub_0086AC38: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0089BB48; pattern=constant; not an original name/prototype
function sub_0089BB48: Byte;
begin
  Result := $1;
end;

// @native VA=$0089CC78; pattern=constant; not an original name/prototype
function sub_0089CC78: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008A27F0; pattern=constant; not an original name/prototype
function sub_008A27F0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008A2AAC; pattern=constant; not an original name/prototype
function sub_008A2AAC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008A2AD4; pattern=constant; not an original name/prototype
function sub_008A2AD4: Byte;
begin
  Result := $1;
end;

// @native VA=$008A2AD8; pattern=constant; not an original name/prototype
function sub_008A2AD8: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008D7434; pattern=constant; not an original name/prototype
function sub_008D7434: Cardinal;
begin
  Result := 0;
end;

// @native VA=$008DE770; pattern=constant; not an original name/prototype
function sub_008DE770: Byte;
begin
  Result := $1;
end;

// @native VA=$008DE774; pattern=constant; not an original name/prototype
function sub_008DE774: Cardinal;
begin
  Result := 0;
end;

// @native VA=$007CA720; pattern=empty; not an original name/prototype
procedure sub_007CA720;
begin
  
end;

// @native VA=$007ED6C4; pattern=empty; not an original name/prototype
procedure sub_007ED6C4;
begin
  
end;

// @native VA=$007F00D8; pattern=empty; not an original name/prototype
procedure sub_007F00D8;
begin
  
end;

// @native VA=$007F9024; pattern=empty; not an original name/prototype
procedure sub_007F9024;
begin
  
end;

// @native VA=$007FFEB8; pattern=empty; not an original name/prototype
procedure sub_007FFEB8;
begin
  
end;

// @native VA=$008033D0; pattern=empty; not an original name/prototype
procedure sub_008033D0;
begin
  
end;

// @native VA=$00850668; pattern=empty; not an original name/prototype
procedure sub_00850668;
begin
  
end;

// @native VA=$00851340; pattern=empty; not an original name/prototype
procedure sub_00851340;
begin
  
end;

// @native VA=$00869254; pattern=empty; not an original name/prototype
procedure sub_00869254;
begin
  
end;

// @native VA=$00869258; pattern=empty; not an original name/prototype
procedure sub_00869258;
begin
  
end;

// @native VA=$0086925C; pattern=empty; not an original name/prototype
procedure sub_0086925C;
begin
  
end;

// @native VA=$00869260; pattern=empty; not an original name/prototype
procedure sub_00869260;
begin
  
end;

// @native VA=$00869E9C; pattern=empty; not an original name/prototype
procedure sub_00869E9C;
begin
  
end;

// @native VA=$0086BF88; pattern=empty; not an original name/prototype
procedure sub_0086BF88;
begin
  
end;

// @native VA=$00884890; pattern=empty; not an original name/prototype
procedure sub_00884890;
begin
  
end;

// @native VA=$008848E4; pattern=empty; not an original name/prototype
procedure sub_008848E4;
begin
  
end;

// @native VA=$00890850; pattern=empty; not an original name/prototype
procedure sub_00890850;
begin
  
end;

// @native VA=$00891324; pattern=empty; not an original name/prototype
procedure sub_00891324;
begin
  
end;

// @native VA=$0089CC7C; pattern=empty; not an original name/prototype
procedure sub_0089CC7C;
begin
  
end;

// @native VA=$0089E554; pattern=empty; not an original name/prototype
procedure sub_0089E554;
begin
  
end;

// @native VA=$008A2AF8; pattern=empty; not an original name/prototype
procedure sub_008A2AF8;
begin
  
end;

// @native VA=$008A2B40; pattern=empty; not an original name/prototype
procedure sub_008A2B40;
begin
  
end;

// @native VA=$008A56F4; pattern=empty; not an original name/prototype
procedure sub_008A56F4;
begin
  
end;

// @native VA=$008B28D8; pattern=empty; not an original name/prototype
procedure sub_008B28D8;
begin
  
end;

// @native VA=$008C8150; pattern=empty; not an original name/prototype
procedure sub_008C8150;
begin
  
end;

// @native VA=$008D1C6C; pattern=empty; not an original name/prototype
procedure sub_008D1C6C;
begin
  
end;

// @native VA=$008D7974; pattern=empty; not an original name/prototype
procedure sub_008D7974;
begin
  
end;

// @native VA=$008D7B90; pattern=empty; not an original name/prototype
procedure sub_008D7B90;
begin
  
end;

// @native VA=$008D7D04; pattern=empty; not an original name/prototype
procedure sub_008D7D04;
begin
  
end;

// @native VA=$008E7058; pattern=empty; not an original name/prototype
procedure sub_008E7058;
begin
  
end;
end.

unit C3NativePrimitives;
interface
type
  C3PU8 = ^Byte;
  C3PU16 = ^Word;
  C3PU32 = ^Cardinal;
function sub_004C0804: Byte;
procedure sub_004C15B8;
function sub_004C3D9C(A: Pointer): Cardinal;
function sub_004C5CE0: Cardinal;
function sub_004C5CE4: Cardinal;
function sub_004C99EC: Cardinal;
procedure sub_004C9A0C;
function sub_004CACA0(A: Pointer): Cardinal;
function sub_004CC3B0(A: Pointer): Byte;
function sub_004CC514: Cardinal;
procedure sub_004CC5F8;
procedure sub_004CC720;
procedure sub_004CC724;
function sub_004CC728: Cardinal;
function sub_004CC738: Cardinal;
procedure sub_004CC784;
procedure sub_004CC790;
function sub_004CCB3C: Cardinal;
function sub_004CCB40: Cardinal;
function sub_004CCB44: Cardinal;
function sub_004CCB48: Cardinal;
procedure sub_004CCB4C;
procedure sub_004CCB50;
procedure sub_004CCB54;
procedure sub_004CCB58;
procedure sub_004CCB5C;
procedure sub_004CCB60;
procedure sub_004CCB64;
function sub_004CCB98: Byte;
function sub_004CCB9C: Byte;
function sub_004CCBA0: Byte;
function sub_004CD228: Byte;
function sub_004CEE64(A: Pointer): Byte;
function sub_004CF694: Cardinal;
function sub_004CF698: Cardinal;
function sub_004D1860(A: Pointer): Cardinal;
function sub_004D1868(A: Pointer): Cardinal;
procedure sub_004D2BB0;
procedure sub_004D2BB4;
procedure sub_004D30F0;
function sub_004D5560: Cardinal;
procedure sub_004D5564;
procedure sub_004E0F54;
function sub_004E9BEC(A: Cardinal): Cardinal;
function sub_004EA108: Cardinal;
procedure sub_004EA124;
function sub_004EA128: Cardinal;
procedure sub_004EA250;
function sub_004EA2E8: Cardinal;
procedure sub_004EA2F0;
procedure sub_004EA308;
function sub_004EA3FC(A: Pointer): Cardinal;
function sub_004EA41C(A: Pointer): Cardinal;
function sub_004EB550: Cardinal;
procedure sub_004EB68C;
procedure sub_004EB690;
procedure sub_004EB7E8;
function sub_004EB8E4: Cardinal;
function sub_004EB8E8: Cardinal;
function sub_004EE5EC(A: Pointer): Cardinal;
function sub_004EE804(A: Pointer): Cardinal;
function sub_004F2210(A: Pointer): Cardinal;
function sub_004F2230(A: Pointer): Cardinal;
function sub_004F24EC: Cardinal;
function sub_004F2C14(A: Pointer): Cardinal;
function sub_004F2C28(A: Pointer): Cardinal;
procedure sub_00506314;
procedure sub_00506318;
procedure sub_00509210(A: Pointer; Value: Byte);
function sub_00509C98(A: Pointer): Cardinal;
procedure sub_0050AE48(A: Pointer; Value: Byte);
function sub_00511110: Byte;
function sub_0051311C(A: Pointer): Cardinal;
function sub_005134B8(A: Pointer): Cardinal;
procedure sub_00513564;
function sub_0051358C: Cardinal;
function sub_00513590: Cardinal;
procedure sub_005136EC;
function sub_00513714: Cardinal;
function sub_00513718: Cardinal;
function sub_00514CDC(A: Pointer): Cardinal;
function sub_005158B0: Byte;
procedure sub_00515E20(A: Pointer; Value: Byte);
procedure sub_00516030;
procedure sub_00516034;
procedure sub_00516038;
procedure sub_0051603C(A: Pointer; Value: Cardinal);
function sub_005161C0: Cardinal;
function sub_005161C4: Cardinal;
procedure sub_005161C8;
function sub_005161CC: Cardinal;
procedure sub_00516590;
procedure sub_005165A4;
function sub_005167A8: Cardinal;
function sub_005167AC: Cardinal;
function sub_005167B0: Cardinal;
function sub_005167B4: Cardinal;
function sub_00516980(A: Pointer): Byte;
function sub_00516A78: Cardinal;
procedure sub_00516A7C;
function sub_0051705C: Cardinal;
function sub_00517060: Cardinal;
function sub_0051937C: Byte;
function sub_0051B288(A: Cardinal): Cardinal;
function sub_0051B4EC(A: Pointer): Cardinal;
function sub_0051B528(A: Cardinal): Cardinal;
function sub_0051CC74: Cardinal;
procedure sub_0051CC78;
function sub_0051CC7C: Cardinal;
function sub_0051CC9C: Cardinal;
function sub_0051D3F8(A: Pointer): Cardinal;
procedure sub_0051D47C(A: Pointer; Value: Cardinal);
procedure sub_0051D480(A: Pointer; Value: Cardinal);
function sub_0051DD04: Byte;
function sub_0051F140: Cardinal;
function sub_0051F988: Cardinal;
function sub_0051FB98: Cardinal;
function sub_0051FBD0: Cardinal;
function sub_0051FFE0: Byte;
function sub_0052074C: Byte;
function sub_00520A20: Byte;
function sub_00520B70: Byte;
function sub_00520D6C: Byte;
function sub_00521F30(A: Cardinal): Cardinal;
function sub_0052ED60: Byte;
function sub_0052F5C4: Byte;
function sub_0053DF84: Cardinal;
procedure sub_0054216C;
procedure sub_0054446C;
procedure sub_00552478;
function sub_0055392C(A: Pointer): Cardinal;
procedure sub_00553934(A: Pointer; Value: Cardinal);
function sub_00556034(A: Pointer): Cardinal;
procedure sub_00556CD4;
procedure sub_005596D0;
procedure sub_0055CE04(A: Pointer; Value: Cardinal);
procedure sub_0055F494;
procedure sub_00567A6C;
procedure sub_00567A70;
function sub_0056DD68(A: Pointer): Byte;
function sub_0057145C(A: Pointer): Byte;
function sub_00571464(A: Pointer): Byte;
function sub_0057146C(A: Pointer): Byte;
function sub_00571474(A: Pointer): Cardinal;
procedure sub_005719E4;
procedure sub_00571F34;
function sub_00571FAC(A: Pointer): Cardinal;
function sub_00572B74(A: Pointer): Cardinal;
function sub_00573AD8(A: Pointer): Cardinal;
function sub_00573DD8(A: Pointer): Cardinal;
procedure sub_00576E04;
procedure sub_00576E30(A: Pointer; Value: Cardinal);
function sub_005794B8(A: Pointer): Cardinal;
procedure sub_0057B0F4;
function sub_0057C5A4(A: Pointer): Cardinal;
function sub_0057C964(A: Pointer): Byte;
function sub_0057C998(A: Pointer): Cardinal;
function sub_0057C9EC(A: Pointer): Byte;
function sub_0057D3A8(A: Pointer): Byte;
procedure sub_0058B680(A: Pointer; Value: Byte);
procedure sub_0058B684(A: Pointer; Value: Byte);
procedure sub_0058B688(A: Pointer; Value: Byte);
procedure sub_0058B69C(A: Pointer; Value: Cardinal);
procedure sub_0058B6A0(A: Pointer; Value: Cardinal);
procedure sub_0058B6A4(A: Pointer; Value: Cardinal);
procedure sub_0058B6A8(A: Pointer; Value: Cardinal);
procedure sub_0058DE50(A: Pointer; Value: Cardinal);
procedure sub_0058EBFC(A: Pointer; Value: Byte);
procedure sub_0058EC00(A: Pointer; Value: Word);
procedure sub_0058EC08(A: Pointer; Value: Word);
procedure sub_0058ED04(A: Pointer; Value: Byte);
procedure sub_005909D4(A: Pointer; Value: Byte);
procedure sub_00592BB4;
procedure sub_00592BB8(A: Pointer; Value: Cardinal);
procedure sub_00593D24;
procedure sub_00593D40;
function sub_00593D44(A: Pointer): Cardinal;
function sub_00593D48(A: Pointer): Cardinal;
procedure sub_00595074(A: Pointer; Value: Cardinal);
function sub_00597E0C(A: Pointer): Cardinal;
function sub_00597F88(A: Pointer): Byte;
procedure sub_00599888(A: Pointer; Value: Cardinal);
procedure sub_0059988C(A: Pointer; Value: Cardinal);
procedure sub_00599900(A: Pointer; Value: Byte);
function sub_0059A328: Byte;
function sub_005A5784(A: Pointer): Cardinal;
procedure sub_005A68BC(A: Pointer; Value: Byte);
procedure sub_005A9D14(A: Pointer; Value: Cardinal);
procedure sub_005AB078;
procedure sub_005AB340;
function sub_005B06A8(A: Pointer): Cardinal;
procedure sub_005B20C4;
procedure sub_005B20C8;
procedure sub_005B20CC;
procedure sub_005B20D0;
procedure sub_005BA710;
procedure sub_005BA714;
procedure sub_005BAD70;
procedure sub_005D56E8;
function sub_005E600C(A: Pointer): Cardinal;
function sub_005E6344: Byte;
procedure sub_005E92F8(A: Pointer; Value: Cardinal);
procedure sub_005E9300;
function sub_005EA0BC: Byte;
function sub_005EA0C0: Byte;
function sub_005EA0C4(A: Pointer): Byte;
function sub_005EA1A0: Cardinal;
function sub_005EA1A4: Cardinal;
procedure sub_005EA51C;
procedure sub_005EA5A4;
function sub_005EA5A8: Byte;
procedure sub_005EA5AC;
function sub_005F1B3C: Byte;
procedure sub_005F6DB8;
procedure sub_005FAD18;
procedure sub_005FB37C;
procedure sub_005FB380;
procedure sub_005FB384;
function sub_00604B30(A: Pointer): Cardinal;
function sub_00605908(A: Pointer): Cardinal;
procedure sub_00605954;
function sub_00605E44: Byte;
function sub_0060EB1C: Cardinal;
function sub_00613DF0: Byte;
function sub_00614A1C: Byte;
function sub_00615588: Byte;
function sub_006181F4: Cardinal;
function sub_00618EA8: Byte;
function sub_0061992C: Byte;
function sub_0061AB34: Cardinal;
function sub_0061EB40: Cardinal;
function sub_0061EED8: Cardinal;
procedure sub_0061F000;
function sub_0061F470: Byte;
function sub_0062063C: Byte;
function sub_00621838: Byte;
function sub_0062259C: Cardinal;
function sub_00625464: Cardinal;
function sub_006262DC: Byte;
function sub_00627168: Byte;
function sub_006275B4: Byte;
function sub_00628A80: Byte;
function sub_0062A024: Byte;
function sub_0062A7F8: Byte;
function sub_00675850: Cardinal;
function sub_006B467C: Cardinal;
function sub_006B4680: Byte;
function sub_006B4684: Cardinal;
function sub_006BCEDC: Cardinal;
function sub_006C9AFC: Byte;
function sub_006CBBD4: Byte;
function sub_006CC124: Byte;
function sub_006CE3F4: Byte;
function sub_006D335C: Byte;
function sub_006D5964: Byte;
function sub_006D5A88: Byte;
function sub_006D5A90(A: Pointer): Byte;
function sub_006D6AC8: Byte;
function sub_006D81D0: Cardinal;
function sub_006ECBE8(A: Pointer): Cardinal;
function sub_006ECC0C(A: Pointer): Byte;
function sub_007047AC(A: Pointer): Byte;
procedure sub_00705D34(A: Pointer; Value: Cardinal);
function sub_007101EC(A: Pointer): Cardinal;
procedure sub_00721230;
procedure sub_0072C0C0;
procedure sub_00735B64(A: Pointer; Value: Byte);
function sub_00736B08(A: Pointer): Cardinal;
procedure sub_007370E4;
procedure sub_007370E8;
procedure sub_007370EC;
procedure sub_0073E6C0(A: Pointer; Value: Byte);
function sub_0073EA68(A: Pointer): Byte;
procedure sub_00740768(A: Pointer; Value: Byte);
function sub_007413D0(A: Pointer): Byte;
function sub_0074148C(A: Pointer): Byte;
procedure sub_0074206C;
function sub_00742094(A: Pointer): Byte;
procedure sub_007422CC;
procedure sub_00742E9C;
procedure sub_00744AF8;
function sub_007604F8(A: Pointer): Cardinal;
procedure sub_0076110C;
procedure sub_00761110;
procedure sub_0076A0B4;
procedure sub_0076AFC4;
procedure sub_007707C8(A: Pointer; Value: Cardinal);
procedure sub_00771CDC(A: Pointer; Value: Cardinal);
function sub_00771CE4(A: Pointer): Cardinal;
procedure sub_007775DC(A: Pointer; Value: Cardinal);
procedure sub_007775E4(A: Pointer; Value: Cardinal);
procedure sub_007775EC(A: Pointer; Value: Cardinal);
procedure sub_0078E444(A: Pointer; Value: Byte);
function sub_00792420: Byte;
function sub_007926CC: Byte;
procedure sub_0079D220;
procedure sub_007A1050;
function sub_007A2390: Cardinal;
procedure sub_007A8C0C(A: Pointer; Value: Byte);
procedure sub_007B1F54(A: Pointer; Value: Cardinal);
implementation
// @native VA=$004C0804; pattern=constant; not an original name/prototype
function sub_004C0804: Byte;
begin
  Result := $1;
end;

// @native VA=$004C15B8; pattern=empty; not an original name/prototype
procedure sub_004C15B8;
begin
  
end;

// @native VA=$004C3D9C; pattern=field_get; not an original name/prototype
function sub_004C3D9C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$004C5CE0; pattern=constant; not an original name/prototype
function sub_004C5CE0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004C5CE4; pattern=constant; not an original name/prototype
function sub_004C5CE4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004C99EC; pattern=constant; not an original name/prototype
function sub_004C99EC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004C9A0C; pattern=empty; not an original name/prototype
procedure sub_004C9A0C;
begin
  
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

// @native VA=$004CC514; pattern=constant; not an original name/prototype
function sub_004CC514: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CC5F8; pattern=empty; not an original name/prototype
procedure sub_004CC5F8;
begin
  
end;

// @native VA=$004CC720; pattern=empty; not an original name/prototype
procedure sub_004CC720;
begin
  
end;

// @native VA=$004CC724; pattern=empty; not an original name/prototype
procedure sub_004CC724;
begin
  
end;

// @native VA=$004CC728; pattern=constant; not an original name/prototype
function sub_004CC728: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CC738; pattern=constant; not an original name/prototype
function sub_004CC738: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CC784; pattern=empty; not an original name/prototype
procedure sub_004CC784;
begin
  
end;

// @native VA=$004CC790; pattern=empty; not an original name/prototype
procedure sub_004CC790;
begin
  
end;

// @native VA=$004CCB3C; pattern=constant; not an original name/prototype
function sub_004CCB3C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CCB40; pattern=constant; not an original name/prototype
function sub_004CCB40: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CCB44; pattern=constant; not an original name/prototype
function sub_004CCB44: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CCB48; pattern=constant; not an original name/prototype
function sub_004CCB48: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CCB4C; pattern=empty; not an original name/prototype
procedure sub_004CCB4C;
begin
  
end;

// @native VA=$004CCB50; pattern=empty; not an original name/prototype
procedure sub_004CCB50;
begin
  
end;

// @native VA=$004CCB54; pattern=empty; not an original name/prototype
procedure sub_004CCB54;
begin
  
end;

// @native VA=$004CCB58; pattern=empty; not an original name/prototype
procedure sub_004CCB58;
begin
  
end;

// @native VA=$004CCB5C; pattern=empty; not an original name/prototype
procedure sub_004CCB5C;
begin
  
end;

// @native VA=$004CCB60; pattern=empty; not an original name/prototype
procedure sub_004CCB60;
begin
  
end;

// @native VA=$004CCB64; pattern=empty; not an original name/prototype
procedure sub_004CCB64;
begin
  
end;

// @native VA=$004CCB98; pattern=constant; not an original name/prototype
function sub_004CCB98: Byte;
begin
  Result := $1;
end;

// @native VA=$004CCB9C; pattern=constant; not an original name/prototype
function sub_004CCB9C: Byte;
begin
  Result := $1;
end;

// @native VA=$004CCBA0; pattern=constant; not an original name/prototype
function sub_004CCBA0: Byte;
begin
  Result := $1;
end;

// @native VA=$004CD228; pattern=constant; not an original name/prototype
function sub_004CD228: Byte;
begin
  Result := $1;
end;

// @native VA=$004CEE64; pattern=field_get; not an original name/prototype
function sub_004CEE64(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $B8)^;
end;

// @native VA=$004CF694; pattern=constant; not an original name/prototype
function sub_004CF694: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004CF698; pattern=constant; not an original name/prototype
function sub_004CF698: Cardinal;
begin
  Result := 0;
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

// @native VA=$004D2BB0; pattern=empty; not an original name/prototype
procedure sub_004D2BB0;
begin
  
end;

// @native VA=$004D2BB4; pattern=empty; not an original name/prototype
procedure sub_004D2BB4;
begin
  
end;

// @native VA=$004D30F0; pattern=empty; not an original name/prototype
procedure sub_004D30F0;
begin
  
end;

// @native VA=$004D5560; pattern=constant; not an original name/prototype
function sub_004D5560: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004D5564; pattern=empty; not an original name/prototype
procedure sub_004D5564;
begin
  
end;

// @native VA=$004E0F54; pattern=empty; not an original name/prototype
procedure sub_004E0F54;
begin
  
end;

// @native VA=$004E9BEC; pattern=scalar_arithmetic; not an original name/prototype
function sub_004E9BEC(A: Cardinal): Cardinal;
begin
  Result := A + $18;
end;

// @native VA=$004EA108; pattern=constant; not an original name/prototype
function sub_004EA108: Cardinal;
begin
  Result := $DE1;
end;

// @native VA=$004EA124; pattern=empty; not an original name/prototype
procedure sub_004EA124;
begin
  
end;

// @native VA=$004EA128; pattern=constant; not an original name/prototype
function sub_004EA128: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004EA250; pattern=empty; not an original name/prototype
procedure sub_004EA250;
begin
  
end;

// @native VA=$004EA2E8; pattern=constant; not an original name/prototype
function sub_004EA2E8: Cardinal;
begin
  Result := $DE1;
end;

// @native VA=$004EA2F0; pattern=empty; not an original name/prototype
procedure sub_004EA2F0;
begin
  
end;

// @native VA=$004EA308; pattern=empty; not an original name/prototype
procedure sub_004EA308;
begin
  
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

// @native VA=$004EB550; pattern=constant; not an original name/prototype
function sub_004EB550: Cardinal;
begin
  Result := $8513;
end;

// @native VA=$004EB68C; pattern=empty; not an original name/prototype
procedure sub_004EB68C;
begin
  
end;

// @native VA=$004EB690; pattern=empty; not an original name/prototype
procedure sub_004EB690;
begin
  
end;

// @native VA=$004EB7E8; pattern=empty; not an original name/prototype
procedure sub_004EB7E8;
begin
  
end;

// @native VA=$004EB8E4; pattern=constant; not an original name/prototype
function sub_004EB8E4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$004EB8E8; pattern=constant; not an original name/prototype
function sub_004EB8E8: Cardinal;
begin
  Result := $3E8;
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

// @native VA=$004F24EC; pattern=constant; not an original name/prototype
function sub_004F24EC: Cardinal;
begin
  Result := $84F5;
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

// @native VA=$00506314; pattern=empty; not an original name/prototype
procedure sub_00506314;
begin
  
end;

// @native VA=$00506318; pattern=empty; not an original name/prototype
procedure sub_00506318;
begin
  
end;

// @native VA=$00509210; pattern=field_set; not an original name/prototype
procedure sub_00509210(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$00509C98; pattern=field_get; not an original name/prototype
function sub_00509C98(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $D4)^;
end;

// @native VA=$0050AE48; pattern=field_set; not an original name/prototype
procedure sub_0050AE48(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $49)^ := Value;
end;

// @native VA=$00511110; pattern=constant; not an original name/prototype
function sub_00511110: Byte;
begin
  Result := $1;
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

// @native VA=$00513564; pattern=empty; not an original name/prototype
procedure sub_00513564;
begin
  
end;

// @native VA=$0051358C; pattern=constant; not an original name/prototype
function sub_0051358C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00513590; pattern=constant; not an original name/prototype
function sub_00513590: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005136EC; pattern=empty; not an original name/prototype
procedure sub_005136EC;
begin
  
end;

// @native VA=$00513714; pattern=constant; not an original name/prototype
function sub_00513714: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00513718; pattern=constant; not an original name/prototype
function sub_00513718: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00514CDC; pattern=field_get; not an original name/prototype
function sub_00514CDC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18)^;
end;

// @native VA=$005158B0; pattern=constant; not an original name/prototype
function sub_005158B0: Byte;
begin
  Result := $1;
end;

// @native VA=$00515E20; pattern=field_set; not an original name/prototype
procedure sub_00515E20(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$00516030; pattern=empty; not an original name/prototype
procedure sub_00516030;
begin
  
end;

// @native VA=$00516034; pattern=empty; not an original name/prototype
procedure sub_00516034;
begin
  
end;

// @native VA=$00516038; pattern=empty; not an original name/prototype
procedure sub_00516038;
begin
  
end;

// @native VA=$0051603C; pattern=field_set; not an original name/prototype
procedure sub_0051603C(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$005161C0; pattern=constant; not an original name/prototype
function sub_005161C0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005161C4; pattern=constant; not an original name/prototype
function sub_005161C4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005161C8; pattern=empty; not an original name/prototype
procedure sub_005161C8;
begin
  
end;

// @native VA=$005161CC; pattern=constant; not an original name/prototype
function sub_005161CC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00516590; pattern=empty; not an original name/prototype
procedure sub_00516590;
begin
  
end;

// @native VA=$005165A4; pattern=empty; not an original name/prototype
procedure sub_005165A4;
begin
  
end;

// @native VA=$005167A8; pattern=constant; not an original name/prototype
function sub_005167A8: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005167AC; pattern=constant; not an original name/prototype
function sub_005167AC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005167B0; pattern=constant; not an original name/prototype
function sub_005167B0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005167B4; pattern=constant; not an original name/prototype
function sub_005167B4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00516980; pattern=field_get; not an original name/prototype
function sub_00516980(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $14)^;
end;

// @native VA=$00516A78; pattern=constant; not an original name/prototype
function sub_00516A78: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00516A7C; pattern=empty; not an original name/prototype
procedure sub_00516A7C;
begin
  
end;

// @native VA=$0051705C; pattern=constant; not an original name/prototype
function sub_0051705C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00517060; pattern=constant; not an original name/prototype
function sub_00517060: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051937C; pattern=constant; not an original name/prototype
function sub_0051937C: Byte;
begin
  Result := $2;
end;

// @native VA=$0051B288; pattern=scalar_arithmetic; not an original name/prototype
function sub_0051B288(A: Cardinal): Cardinal;
begin
  Result := A and $7F;
end;

// @native VA=$0051B4EC; pattern=field_get; not an original name/prototype
function sub_0051B4EC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $0)^;
end;

// @native VA=$0051B528; pattern=scalar_arithmetic; not an original name/prototype
function sub_0051B528(A: Cardinal): Cardinal;
begin
  Result := A and $7F;
end;

// @native VA=$0051CC74; pattern=constant; not an original name/prototype
function sub_0051CC74: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051CC78; pattern=empty; not an original name/prototype
procedure sub_0051CC78;
begin
  
end;

// @native VA=$0051CC7C; pattern=constant; not an original name/prototype
function sub_0051CC7C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051CC9C; pattern=constant; not an original name/prototype
function sub_0051CC9C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051D3F8; pattern=field_get; not an original name/prototype
function sub_0051D3F8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $70)^;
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

// @native VA=$0051DD04; pattern=constant; not an original name/prototype
function sub_0051DD04: Byte;
begin
  Result := $6;
end;

// @native VA=$0051F140; pattern=constant; not an original name/prototype
function sub_0051F140: Cardinal;
begin
  Result := $40;
end;

// @native VA=$0051F988; pattern=constant; not an original name/prototype
function sub_0051F988: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051FB98; pattern=constant; not an original name/prototype
function sub_0051FB98: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051FBD0; pattern=constant; not an original name/prototype
function sub_0051FBD0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0051FFE0; pattern=constant; not an original name/prototype
function sub_0051FFE0: Byte;
begin
  Result := $6;
end;

// @native VA=$0052074C; pattern=constant; not an original name/prototype
function sub_0052074C: Byte;
begin
  Result := $5;
end;

// @native VA=$00520A20; pattern=constant; not an original name/prototype
function sub_00520A20: Byte;
begin
  Result := $4;
end;

// @native VA=$00520B70; pattern=constant; not an original name/prototype
function sub_00520B70: Byte;
begin
  Result := $7;
end;

// @native VA=$00520D6C; pattern=constant; not an original name/prototype
function sub_00520D6C: Byte;
begin
  Result := $3;
end;

// @native VA=$00521F30; pattern=scalar_arithmetic; not an original name/prototype
function sub_00521F30(A: Cardinal): Cardinal;
begin
  Result := A + $20;
end;

// @native VA=$0052ED60; pattern=constant; not an original name/prototype
function sub_0052ED60: Byte;
begin
  Result := $1;
end;

// @native VA=$0052F5C4; pattern=constant; not an original name/prototype
function sub_0052F5C4: Byte;
begin
  Result := $1;
end;

// @native VA=$0053DF84; pattern=constant; not an original name/prototype
function sub_0053DF84: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0054216C; pattern=empty; not an original name/prototype
procedure sub_0054216C;
begin
  
end;

// @native VA=$0054446C; pattern=empty; not an original name/prototype
procedure sub_0054446C;
begin
  
end;

// @native VA=$00552478; pattern=empty; not an original name/prototype
procedure sub_00552478;
begin
  
end;

// @native VA=$0055392C; pattern=field_get; not an original name/prototype
function sub_0055392C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $E0)^;
end;

// @native VA=$00553934; pattern=field_set; not an original name/prototype
procedure sub_00553934(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $E0)^ := Value;
end;

// @native VA=$00556034; pattern=field_get; not an original name/prototype
function sub_00556034(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $28)^;
end;

// @native VA=$00556CD4; pattern=empty; not an original name/prototype
procedure sub_00556CD4;
begin
  
end;

// @native VA=$005596D0; pattern=empty; not an original name/prototype
procedure sub_005596D0;
begin
  
end;

// @native VA=$0055CE04; pattern=field_set; not an original name/prototype
procedure sub_0055CE04(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $10)^ := Value;
end;

// @native VA=$0055F494; pattern=empty; not an original name/prototype
procedure sub_0055F494;
begin
  
end;

// @native VA=$00567A6C; pattern=empty; not an original name/prototype
procedure sub_00567A6C;
begin
  
end;

// @native VA=$00567A70; pattern=empty; not an original name/prototype
procedure sub_00567A70;
begin
  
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

// @native VA=$005719E4; pattern=empty; not an original name/prototype
procedure sub_005719E4;
begin
  
end;

// @native VA=$00571F34; pattern=empty; not an original name/prototype
procedure sub_00571F34;
begin
  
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

// @native VA=$00576E04; pattern=empty; not an original name/prototype
procedure sub_00576E04;
begin
  
end;

// @native VA=$00576E30; pattern=field_set; not an original name/prototype
procedure sub_00576E30(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$005794B8; pattern=field_get; not an original name/prototype
function sub_005794B8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4C)^;
end;

// @native VA=$0057B0F4; pattern=empty; not an original name/prototype
procedure sub_0057B0F4;
begin
  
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

// @native VA=$0058DE50; pattern=field_set; not an original name/prototype
procedure sub_0058DE50(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $C0)^ := Value;
end;

// @native VA=$0058EBFC; pattern=field_set; not an original name/prototype
procedure sub_0058EBFC(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $16)^ := Value;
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

// @native VA=$0058ED04; pattern=field_set; not an original name/prototype
procedure sub_0058ED04(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $3A)^ := Value;
end;

// @native VA=$005909D4; pattern=field_set; not an original name/prototype
procedure sub_005909D4(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $A8)^ := Value;
end;

// @native VA=$00592BB4; pattern=empty; not an original name/prototype
procedure sub_00592BB4;
begin
  
end;

// @native VA=$00592BB8; pattern=field_set; not an original name/prototype
procedure sub_00592BB8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $4)^ := Value;
end;

// @native VA=$00593D24; pattern=empty; not an original name/prototype
procedure sub_00593D24;
begin
  
end;

// @native VA=$00593D40; pattern=empty; not an original name/prototype
procedure sub_00593D40;
begin
  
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

// @native VA=$00595074; pattern=field_set; not an original name/prototype
procedure sub_00595074(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $6C)^ := Value;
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

// @native VA=$0059A328; pattern=constant; not an original name/prototype
function sub_0059A328: Byte;
begin
  Result := $1;
end;

// @native VA=$005A5784; pattern=field_get; not an original name/prototype
function sub_005A5784(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$005A68BC; pattern=field_set; not an original name/prototype
procedure sub_005A68BC(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$005A9D14; pattern=field_set; not an original name/prototype
procedure sub_005A9D14(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $268)^ := Value;
end;

// @native VA=$005AB078; pattern=empty; not an original name/prototype
procedure sub_005AB078;
begin
  
end;

// @native VA=$005AB340; pattern=empty; not an original name/prototype
procedure sub_005AB340;
begin
  
end;

// @native VA=$005B06A8; pattern=field_get; not an original name/prototype
function sub_005B06A8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $4)^;
end;

// @native VA=$005B20C4; pattern=empty; not an original name/prototype
procedure sub_005B20C4;
begin
  
end;

// @native VA=$005B20C8; pattern=empty; not an original name/prototype
procedure sub_005B20C8;
begin
  
end;

// @native VA=$005B20CC; pattern=empty; not an original name/prototype
procedure sub_005B20CC;
begin
  
end;

// @native VA=$005B20D0; pattern=empty; not an original name/prototype
procedure sub_005B20D0;
begin
  
end;

// @native VA=$005BA710; pattern=empty; not an original name/prototype
procedure sub_005BA710;
begin
  
end;

// @native VA=$005BA714; pattern=empty; not an original name/prototype
procedure sub_005BA714;
begin
  
end;

// @native VA=$005BAD70; pattern=empty; not an original name/prototype
procedure sub_005BAD70;
begin
  
end;

// @native VA=$005D56E8; pattern=empty; not an original name/prototype
procedure sub_005D56E8;
begin
  
end;

// @native VA=$005E600C; pattern=field_get; not an original name/prototype
function sub_005E600C(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $208)^;
end;

// @native VA=$005E6344; pattern=constant; not an original name/prototype
function sub_005E6344: Byte;
begin
  Result := $1;
end;

// @native VA=$005E92F8; pattern=field_set; not an original name/prototype
procedure sub_005E92F8(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $240)^ := Value;
end;

// @native VA=$005E9300; pattern=empty; not an original name/prototype
procedure sub_005E9300;
begin
  
end;

// @native VA=$005EA0BC; pattern=constant; not an original name/prototype
function sub_005EA0BC: Byte;
begin
  Result := $1;
end;

// @native VA=$005EA0C0; pattern=constant; not an original name/prototype
function sub_005EA0C0: Byte;
begin
  Result := $1;
end;

// @native VA=$005EA0C4; pattern=field_get; not an original name/prototype
function sub_005EA0C4(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $219)^;
end;

// @native VA=$005EA1A0; pattern=constant; not an original name/prototype
function sub_005EA1A0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005EA1A4; pattern=constant; not an original name/prototype
function sub_005EA1A4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$005EA51C; pattern=empty; not an original name/prototype
procedure sub_005EA51C;
begin
  
end;

// @native VA=$005EA5A4; pattern=empty; not an original name/prototype
procedure sub_005EA5A4;
begin
  
end;

// @native VA=$005EA5A8; pattern=constant; not an original name/prototype
function sub_005EA5A8: Byte;
begin
  Result := $1;
end;

// @native VA=$005EA5AC; pattern=empty; not an original name/prototype
procedure sub_005EA5AC;
begin
  
end;

// @native VA=$005F1B3C; pattern=constant; not an original name/prototype
function sub_005F1B3C: Byte;
begin
  Result := $1;
end;

// @native VA=$005F6DB8; pattern=empty; not an original name/prototype
procedure sub_005F6DB8;
begin
  
end;

// @native VA=$005FAD18; pattern=empty; not an original name/prototype
procedure sub_005FAD18;
begin
  
end;

// @native VA=$005FB37C; pattern=empty; not an original name/prototype
procedure sub_005FB37C;
begin
  
end;

// @native VA=$005FB380; pattern=empty; not an original name/prototype
procedure sub_005FB380;
begin
  
end;

// @native VA=$005FB384; pattern=empty; not an original name/prototype
procedure sub_005FB384;
begin
  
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

// @native VA=$00605954; pattern=empty; not an original name/prototype
procedure sub_00605954;
begin
  
end;

// @native VA=$00605E44; pattern=constant; not an original name/prototype
function sub_00605E44: Byte;
begin
  Result := $1;
end;

// @native VA=$0060EB1C; pattern=constant; not an original name/prototype
function sub_0060EB1C: Cardinal;
begin
  Result := $1;
end;

// @native VA=$00613DF0; pattern=constant; not an original name/prototype
function sub_00613DF0: Byte;
begin
  Result := $1;
end;

// @native VA=$00614A1C; pattern=constant; not an original name/prototype
function sub_00614A1C: Byte;
begin
  Result := $1;
end;

// @native VA=$00615588; pattern=constant; not an original name/prototype
function sub_00615588: Byte;
begin
  Result := $1;
end;

// @native VA=$006181F4; pattern=constant; not an original name/prototype
function sub_006181F4: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00618EA8; pattern=constant; not an original name/prototype
function sub_00618EA8: Byte;
begin
  Result := $1;
end;

// @native VA=$0061992C; pattern=constant; not an original name/prototype
function sub_0061992C: Byte;
begin
  Result := $1;
end;

// @native VA=$0061AB34; pattern=constant; not an original name/prototype
function sub_0061AB34: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0061EB40; pattern=constant; not an original name/prototype
function sub_0061EB40: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0061EED8; pattern=constant; not an original name/prototype
function sub_0061EED8: Cardinal;
begin
  Result := 0;
end;

// @native VA=$0061F000; pattern=empty; not an original name/prototype
procedure sub_0061F000;
begin
  
end;

// @native VA=$0061F470; pattern=constant; not an original name/prototype
function sub_0061F470: Byte;
begin
  Result := $1;
end;

// @native VA=$0062063C; pattern=constant; not an original name/prototype
function sub_0062063C: Byte;
begin
  Result := $1;
end;

// @native VA=$00621838; pattern=constant; not an original name/prototype
function sub_00621838: Byte;
begin
  Result := $1;
end;

// @native VA=$0062259C; pattern=constant; not an original name/prototype
function sub_0062259C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$00625464; pattern=constant; not an original name/prototype
function sub_00625464: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006262DC; pattern=constant; not an original name/prototype
function sub_006262DC: Byte;
begin
  Result := $1;
end;

// @native VA=$00627168; pattern=constant; not an original name/prototype
function sub_00627168: Byte;
begin
  Result := $1;
end;

// @native VA=$006275B4; pattern=constant; not an original name/prototype
function sub_006275B4: Byte;
begin
  Result := $1;
end;

// @native VA=$00628A80; pattern=constant; not an original name/prototype
function sub_00628A80: Byte;
begin
  Result := $1;
end;

// @native VA=$0062A024; pattern=constant; not an original name/prototype
function sub_0062A024: Byte;
begin
  Result := $1;
end;

// @native VA=$0062A7F8; pattern=constant; not an original name/prototype
function sub_0062A7F8: Byte;
begin
  Result := $1;
end;

// @native VA=$00675850; pattern=constant; not an original name/prototype
function sub_00675850: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006B467C; pattern=constant; not an original name/prototype
function sub_006B467C: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006B4680; pattern=constant; not an original name/prototype
function sub_006B4680: Byte;
begin
  Result := $1;
end;

// @native VA=$006B4684; pattern=constant; not an original name/prototype
function sub_006B4684: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006BCEDC; pattern=constant; not an original name/prototype
function sub_006BCEDC: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006C9AFC; pattern=constant; not an original name/prototype
function sub_006C9AFC: Byte;
begin
  Result := $1;
end;

// @native VA=$006CBBD4; pattern=constant; not an original name/prototype
function sub_006CBBD4: Byte;
begin
  Result := $1;
end;

// @native VA=$006CC124; pattern=constant; not an original name/prototype
function sub_006CC124: Byte;
begin
  Result := $1;
end;

// @native VA=$006CE3F4; pattern=constant; not an original name/prototype
function sub_006CE3F4: Byte;
begin
  Result := $1;
end;

// @native VA=$006D335C; pattern=constant; not an original name/prototype
function sub_006D335C: Byte;
begin
  Result := $1;
end;

// @native VA=$006D5964; pattern=constant; not an original name/prototype
function sub_006D5964: Byte;
begin
  Result := $1;
end;

// @native VA=$006D5A88; pattern=constant; not an original name/prototype
function sub_006D5A88: Byte;
begin
  Result := $1;
end;

// @native VA=$006D5A90; pattern=field_get; not an original name/prototype
function sub_006D5A90(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $10)^;
end;

// @native VA=$006D6AC8; pattern=constant; not an original name/prototype
function sub_006D6AC8: Byte;
begin
  Result := $1;
end;

// @native VA=$006D81D0; pattern=constant; not an original name/prototype
function sub_006D81D0: Cardinal;
begin
  Result := 0;
end;

// @native VA=$006ECBE8; pattern=field_get; not an original name/prototype
function sub_006ECBE8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $0)^;
end;

// @native VA=$006ECC0C; pattern=field_get; not an original name/prototype
function sub_006ECC0C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $7)^;
end;

// @native VA=$007047AC; pattern=field_get; not an original name/prototype
function sub_007047AC(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $298)^;
end;

// @native VA=$00705D34; pattern=field_set; not an original name/prototype
procedure sub_00705D34(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $4C)^ := Value;
end;

// @native VA=$007101EC; pattern=field_get; not an original name/prototype
function sub_007101EC(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $58)^;
end;

// @native VA=$00721230; pattern=empty; not an original name/prototype
procedure sub_00721230;
begin
  
end;

// @native VA=$0072C0C0; pattern=empty; not an original name/prototype
procedure sub_0072C0C0;
begin
  
end;

// @native VA=$00735B64; pattern=field_set; not an original name/prototype
procedure sub_00735B64(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $F1)^ := Value;
end;

// @native VA=$00736B08; pattern=field_get; not an original name/prototype
function sub_00736B08(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $20)^;
end;

// @native VA=$007370E4; pattern=empty; not an original name/prototype
procedure sub_007370E4;
begin
  
end;

// @native VA=$007370E8; pattern=empty; not an original name/prototype
procedure sub_007370E8;
begin
  
end;

// @native VA=$007370EC; pattern=empty; not an original name/prototype
procedure sub_007370EC;
begin
  
end;

// @native VA=$0073E6C0; pattern=field_set; not an original name/prototype
procedure sub_0073E6C0(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $C)^ := Value;
end;

// @native VA=$0073EA68; pattern=field_get; not an original name/prototype
function sub_0073EA68(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $50)^;
end;

// @native VA=$00740768; pattern=field_set; not an original name/prototype
procedure sub_00740768(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $104)^ := Value;
end;

// @native VA=$007413D0; pattern=field_get; not an original name/prototype
function sub_007413D0(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $4C)^;
end;

// @native VA=$0074148C; pattern=field_get; not an original name/prototype
function sub_0074148C(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $90)^;
end;

// @native VA=$0074206C; pattern=empty; not an original name/prototype
procedure sub_0074206C;
begin
  
end;

// @native VA=$00742094; pattern=field_get; not an original name/prototype
function sub_00742094(A: Pointer): Byte;
begin
  Result := C3PU8(Cardinal(A) + $D4)^;
end;

// @native VA=$007422CC; pattern=empty; not an original name/prototype
procedure sub_007422CC;
begin
  
end;

// @native VA=$00742E9C; pattern=empty; not an original name/prototype
procedure sub_00742E9C;
begin
  
end;

// @native VA=$00744AF8; pattern=empty; not an original name/prototype
procedure sub_00744AF8;
begin
  
end;

// @native VA=$007604F8; pattern=field_get; not an original name/prototype
function sub_007604F8(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $1C)^;
end;

// @native VA=$0076110C; pattern=empty; not an original name/prototype
procedure sub_0076110C;
begin
  
end;

// @native VA=$00761110; pattern=empty; not an original name/prototype
procedure sub_00761110;
begin
  
end;

// @native VA=$0076A0B4; pattern=empty; not an original name/prototype
procedure sub_0076A0B4;
begin
  
end;

// @native VA=$0076AFC4; pattern=empty; not an original name/prototype
procedure sub_0076AFC4;
begin
  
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

// @native VA=$00771CE4; pattern=field_get; not an original name/prototype
function sub_00771CE4(A: Pointer): Cardinal;
begin
  Result := C3PU32(Cardinal(A) + $18C)^;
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

// @native VA=$0078E444; pattern=field_set; not an original name/prototype
procedure sub_0078E444(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C)^ := Value;
end;

// @native VA=$00792420; pattern=constant; not an original name/prototype
function sub_00792420: Byte;
begin
  Result := $1;
end;

// @native VA=$007926CC; pattern=constant; not an original name/prototype
function sub_007926CC: Byte;
begin
  Result := $1;
end;

// @native VA=$0079D220; pattern=empty; not an original name/prototype
procedure sub_0079D220;
begin
  
end;

// @native VA=$007A1050; pattern=empty; not an original name/prototype
procedure sub_007A1050;
begin
  
end;

// @native VA=$007A2390; pattern=constant; not an original name/prototype
function sub_007A2390: Cardinal;
begin
  Result := 0;
end;

// @native VA=$007A8C0C; pattern=field_set; not an original name/prototype
procedure sub_007A8C0C(A: Pointer; Value: Byte);
begin
  C3PU8(Cardinal(A) + $1C8)^ := Value;
end;

// @native VA=$007B1F54; pattern=field_set; not an original name/prototype
procedure sub_007B1F54(A: Pointer; Value: Cardinal);
begin
  C3PU32(Cardinal(A) + $34)^ := Value;
end;
end.

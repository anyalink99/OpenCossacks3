unit C3NativePrimitives;
interface
type
  C3PU8 = ^Byte;
  C3PU16 = ^Word;
  C3PU32 = ^Cardinal;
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
procedure sub_00742054(A: Pointer);
procedure sub_005D1EE8(A: Pointer);
procedure sub_0051B4CC(A: Pointer);
function sub_005E9480(Frame: PChar): Boolean; cdecl;
procedure sub_0052137C(A: Pointer);
procedure sub_0052D7C4(A: Pointer);
procedure sub_0051B298(A: Pointer);
implementation
// @native VA=$00742054; pattern=constant_field_set; not an original name/prototype
procedure sub_00742054(A: Pointer);
begin
  PC3Field32_010C(A)^.Value := $3F800000;
  PC3Field32_0110(A)^.Value := $3F000000;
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

// @native VA=$005E9480; pattern=frame_bit_test; not an original name/prototype
function sub_005E9480(Frame: PChar): Boolean; cdecl;
begin
  Result := (Ord(Frame[-9]) and $4) <> 0;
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

// @native VA=$0051B298; pattern=constant_field_set; not an original name/prototype
procedure sub_0051B298(A: Pointer);
begin
  PC3Field8_0000(A)^.Value := $0;
  PC3Field8_0001(A)^.Value := $0;
end;
end.

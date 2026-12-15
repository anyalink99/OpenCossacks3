unit x64_Argument;

interface

uses x64_Types, dsBase, x64_Immediate, x64_Memory, x64_Registers;

type
  TX64_ArgumentType = (x64atype_None, x64atype_Register, x64atype_Memory,
    x64atype_Immediate); // @size $01
  TX64_ArgumentState = (
    x64astate_None, x64astate_ImmToRelative, x64astate_AddressRelative,
    x64astate_AddressAbsolute, x64astate_AddressVariable, x64astate_Size,
    x64astate_SizeScale, x64astate_SizeAdd,
    x64astate_ProgramStackVarsSize, x64astate_ProgramStackArgsSize); // @size 1

  TX64_ArgInfo = packed object // @size $06
    Kind: TX64_ArgumentType; // @offset $00
    DataType: TX64_DataType; // @offset $01
    SizeCode: TX64_Size; // @offset $02
    Sign: TX64_Sign; // @offset $03
    RegisterType: TX64_RegisterType; // @offset $04
    Registers: TX64_RegisterCodes; // @offset $05
    procedure Reset; // @addr $51B5B0
  end;
  PX64_ArgInfo = ^TX64_ArgInfo;

  TX64_Argument = object // @size $19
    Kind: TX64_ArgumentType; // @offset $00
    SizeCode: TX64_Size; // @offset $01
    Reg: TX64_Register; // @offset $02
    Memory: TX64_Memory; // @offset $04
    Immediate: TX64_Immediate; // @offset $0D
    Value: TDSBaseObject; // @offset $14
    ValueKind: TX64_ArgumentState; // @offset $18
    procedure Reset(NewKind: TX64_ArgumentType); // @addr $51B584
  end;
  PX64_Argument = ^TX64_Argument;

function x64_ToString(const Argument: TX64_Argument): AnsiString; // @unbound

implementation

function x64_ToString(const Argument: TX64_Argument): AnsiString;
begin
  Result := '';
  with Argument do
    if Value <> nil then
      case Kind of
        x64atype_Register: Result := x64_Registers.x64_ToString(Reg, False, SizeCode) + ' (' + Value.ToString + ')';
        x64atype_Memory: Result := '[' + x64_Memory.x64_ToString(Memory, False, False, x64size_32) + ' (' + Value.ToString + ') ]';
        x64atype_Immediate: Result := x64_Immediate.x64_ToString(Immediate, True) + ' (' + Value.ToString + ')';
      else
        Result := '(' + Value.ToString + ')';
      end
    else
      case Kind of
        x64atype_Register: Result := x64_Registers.x64_ToString(Reg, False, SizeCode);
        x64atype_Memory: Result := '[' + x64_Memory.x64_ToString(Memory, False, False, x64size_32) + ']';
        x64atype_Immediate: Result := x64_Immediate.x64_ToString(Immediate, True);
      end;
end;

{ @routine $51B584 TX64_Argument_Reset }
procedure TX64_Argument.Reset(NewKind: TX64_ArgumentType);
begin
  Kind := NewKind;
  SizeCode := x64size_0;
  Value := nil;
  ValueKind := x64astate_None;
  Reg.Reset;
  Memory.Reset;
  Immediate.Reset;
end;
{ @end $51B584 }

{ @routine $51B5B0 TX64_ArgInfo_Reset }
procedure TX64_ArgInfo.Reset;
begin
  Kind := x64atype_None;
  DataType := x64dtype_None;
  SizeCode := x64size_0;
  RegisterType := x64reg_None;
  Registers := [];
end;
{ @end $51B5B0 }

// @unit-initialization $51B600
// @unit-finalization $51B5D0
initialization
finalization
end.

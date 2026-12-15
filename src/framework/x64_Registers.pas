unit x64_Registers;

interface

uses x64_Types;

type
  TX64_RegisterType = (x64reg_None, x64reg_Reg, x64reg_Mmx, x64reg_Xmm,
    x64reg_FpuReg, x64reg_sReg, x64reg_cReg, x64reg_dReg); // @size $01
  TX64_RegisterTypes = set of TX64_RegisterType; // @size $01
  TX64_RegisterCode = (
    x64reg_Code0, x64reg_Code1, x64reg_Code2, x64reg_Code3, x64reg_Code4, x64reg_Code5,
    x64reg_Code6, x64reg_Code7); // @size 1
  TX64_RegisterCodes = set of TX64_RegisterCode; // @size $01
  TX64_Register = packed object // @size $02
    RegisterType: TX64_RegisterType; // @offset $00
    Code: TX64_RegisterCode; // @offset $01
    procedure Reset; // @addr $51B298
  end;

function x64_RegCodeToIndex(Code: TX64_RegisterCode): Integer; // @addr $51B288
function x64_RegIndexToCode(Index: Integer): TX64_RegisterCode; // @addr $51B28C

function x64_ToString(const Reg: TX64_Register; ExtendedRegister: Boolean; Size: TX64_Size): AnsiString; // @unbound

implementation

function x64_ToString(const Reg: TX64_Register; ExtendedRegister: Boolean; Size: TX64_Size): AnsiString;
const
  LegacyByteRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('AL', 'CL', 'DL', 'BL', 'AH/SPL', 'CH/BPL', 'DH/SIL', 'BH/DIL'); // @addr $8F5ED0
  LegacyWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('AX', 'CX', 'DX', 'BX', 'SP', 'BP', 'SI', 'DI'); // @addr $8F5EF0
  LegacyDWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('EAX', 'ECX', 'EDX', 'EBX', 'ESP', 'EBP', 'ESI', 'EDI'); // @addr $8F5F10
  LegacyQWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('RAX', 'RCX', 'RDX', 'RBX', 'RSP', 'RBP', 'RSI', 'RDI'); // @addr $8F5F30
  LegacyMMXRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7'); // @addr $8F5F50
  LegacyXMMRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('XMM0', 'XMM1', 'XMM2', 'XMM3', 'XMM4', 'XMM5', 'XMM6', 'XMM7'); // @addr $8F5F70
  LegacySegmentRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-'); // @addr $8F5F90
  LegacyControlRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('CR0', 'CR1', 'CR2', 'CR3', 'CR4', 'CR5', 'CR6', 'CR7'); // @addr $8F5FB0
  LegacyDebugRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('DR0', 'DR1', 'DR2', 'DR3', 'DR4', 'DR5', 'DR6', 'DR7'); // @addr $8F5FD0
  ExtendedByteRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('R8B', 'R9B', 'R10B', 'R11B', 'R12B', 'R13B', 'R14B', 'R15B'); // @addr $8F5FF0
  ExtendedWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('R8W', 'R9W', 'R10W', 'R11W', 'R12W', 'R13W', 'R14W', 'R15W'); // @addr $8F6010
  ExtendedDWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('R8D', 'R9D', 'R10D', 'R11D', 'R12D', 'R13D', 'R14D', 'R15D'); // @addr $8F6030
  ExtendedQWordRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('R8', 'R9', 'R10', 'R11', 'R12', 'R13', 'R14', 'R15'); // @addr $8F6050
  ExtendedMMXRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7'); // @addr $8F6070
  ExtendedXMMRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('XMM8', 'XMM9', 'XMM10', 'XMM11', 'XMM12', 'XMM13', 'XMM14', 'XMM15'); // @addr $8F6090
  ExtendedSegmentRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-'); // @addr $8F60B0
  ExtendedControlRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('CR8', 'CR9', 'CR10', 'CR11', 'CR12', 'CR13', 'CR14', 'CR15'); // @addr $8F60D0
  ExtendedDebugRegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('DR8', 'DR9', 'DR10', 'DR11', 'DR12', 'DR13', 'DR14', 'DR15'); // @addr $8F60F0
  X87RegisterNames: array[TX64_RegisterCode] of AnsiString =
    ('ST0', 'ST1', 'ST2', 'ST3', 'ST4', 'ST5', 'ST6', 'ST7'); // @addr $8F6110
begin
  Result := '';
  if ExtendedRegister then
  begin
    case Reg.RegisterType of
      x64reg_Reg:
        case Size of
          x64size_8: Result := ExtendedByteRegisterNames[Reg.Code];
          x64size_16: Result := ExtendedWordRegisterNames[Reg.Code];
          x64size_32: Result := ExtendedDWordRegisterNames[Reg.Code];
          x64size_64: Result := ExtendedQWordRegisterNames[Reg.Code];
        end;
      x64reg_Mmx: Result := ExtendedMMXRegisterNames[Reg.Code];
      x64reg_Xmm: Result := ExtendedXMMRegisterNames[Reg.Code];
      x64reg_FpuReg: Result := X87RegisterNames[Reg.Code];
      x64reg_sReg: Result := ExtendedSegmentRegisterNames[Reg.Code];
      x64reg_cReg: Result := ExtendedControlRegisterNames[Reg.Code];
      x64reg_dReg: Result := ExtendedDebugRegisterNames[Reg.Code];
    end;
  end
  else
  begin
    case Reg.RegisterType of
      x64reg_Reg:
        case Size of
          x64size_8: Result := LegacyByteRegisterNames[Reg.Code];
          x64size_16: Result := LegacyWordRegisterNames[Reg.Code];
          x64size_32: Result := LegacyDWordRegisterNames[Reg.Code];
          x64size_64: Result := LegacyQWordRegisterNames[Reg.Code];
        end;
      x64reg_Mmx: Result := LegacyMMXRegisterNames[Reg.Code];
      x64reg_Xmm: Result := LegacyXMMRegisterNames[Reg.Code];
      x64reg_FpuReg: Result := X87RegisterNames[Reg.Code];
      x64reg_sReg: Result := LegacySegmentRegisterNames[Reg.Code];
      x64reg_cReg: Result := LegacyControlRegisterNames[Reg.Code];
      x64reg_dReg: Result := LegacyDebugRegisterNames[Reg.Code];
    end;
  end;
end;

{ @routine $51B288 x64_RegCodeToIndex }
function x64_RegCodeToIndex(Code: TX64_RegisterCode): Integer;
begin
  Result := Ord(Code);
end;
{ @end $51B288 }

{ @routine $51B28C x64_RegIndexToCode }
function x64_RegIndexToCode(Index: Integer): TX64_RegisterCode;
begin
  if (Index >= 0) and (Index <= 7) then
    Result := TX64_RegisterCode(Index)
  else
    Result := x64reg_Code0;
end;
{ @end $51B28C }

{ @routine $51B298 TX64_Register_Reset }
procedure TX64_Register.Reset;
begin
  RegisterType := x64reg_None;
  Code := x64reg_Code0;
end;
{ @end $51B298 }

// @unit-initialization $51B464
// @unit-finalization $51B2A0
end.

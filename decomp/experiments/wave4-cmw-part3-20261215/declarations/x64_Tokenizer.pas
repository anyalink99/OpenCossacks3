unit x64_Tokenizer;

interface

uses dsCommon;

type
  TX64_ArgumentType = (x64atype_None, x64atype_Register, x64atype_Memory,
    x64atype_Immediate);
  TX64_DataType = (x64dtype_None, x64dtype_Integer, x64dtype_Float);
  TX64_Size = (x64size_0, x64size_8, x64size_16, x64size_32, x64size_64,
    x64size_80, x64size_128);
  TX64_Sign = (x64sign_None, x64sign_Signed, x64sign_Unsigned);
  TX64_RegisterType = (x64reg_None, x64reg_Reg, x64reg_Mmx, x64reg_Xmm,
    x64reg_FpuReg, x64reg_sReg, x64reg_cReg, x64reg_dReg);
  TX64_RegisterCode = (x64reg_Code0, x64reg_Code1, x64reg_Code2, x64reg_Code3,
    x64reg_Code4, x64reg_Code5, x64reg_Code6, x64reg_Code7);
  TX64_RegisterCodes = set of TX64_RegisterCode;

  TX64_ArgInfo = packed record
    Kind: TX64_ArgumentType;                     { $00 }
    DataType: TX64_DataType;                     { $01 }
    Member1185: TX64_Size;                         { $02 }
    Sign: TX64_Sign;                             { $03 }
    Member1127: TX64_RegisterType;             { $04 }
    Registers: TX64_RegisterCodes;               { $05 }
  end;

  TX64_Token = class(TDSToken)
  public
    Argument: TX64_ArgInfo;                      { $20 }
    Reserved: Integer;                           { $28 }
  end;

implementation

end.

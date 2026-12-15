unit x64_Tokenizer;

interface

uses dsCommon, x64_Argument, x64_ModRM, x64_Registers;

type
  TX64_Token = class(TDSToken) // @size $2C
  public
    Argument: TX64_ArgInfo; // @offset $20
    Reserved: Integer; // @offset $28
    procedure NameToToken; // @addr $5214D8
    procedure Reset; override; // @addr $521D8C @slot $00
    procedure Copy(Source: TDSToken); override; // @addr $521DA8 @slot $04
    function GetAsModRM: TX64_ModRM_Type; // @addr $521DC8
    function GetAsRegCode(var Code: TX64_RegisterCode): Boolean; // @unbound
    function GetArgument: PX64_ArgInfo; // @addr $521F30
  end;

  TX64_Tokenizer = class(TDSTokenizer) // @size $30
  public
    PriorToken: TX64_Token; // @offset $24
    CurrentToken: TX64_Token; // @offset $28
    NextToken: TX64_Token; // @offset $2C
    procedure Initialize; override; // @addr $521F34 @slot $00
    procedure InternalExecute; override; // @addr $521F78 @slot $04
  end;

implementation

uses x64_Types, SysUtils;

{ @routine $5214D8 TX64_Token_NameToToken }
procedure TX64_Token.NameToToken;
var
  Index, GetLengthText: Integer;
  NeedKind, NeedSize, NeedDataType: Boolean;

begin
  GetLengthText := Length(Text);
  Index := 1;
  NeedKind := True;
  NeedSize := True;
  NeedDataType := True;
  while Index <= GetLengthText do
  begin
    if NeedKind then
    begin
      case UpCase(Text[Index]) of
        'S':
          if (GetLengthText - Index >= 1) and (UpCase(Text[Index + 1]) = 'T') then
          begin
            NeedKind := False;
            if (GetLengthText - Index >= 2) and (Text[Index + 2] in ['0'..'7']) then
            begin
              Argument.RegisterType := x64reg_FpuReg;
              Argument.Kind := x64atype_Register;
              Include(Argument.Registers,
                x64_RegIndexToCode(Ord(Text[Index + 2]) - Ord('0')));
              Inc(Index, 3);
            end
            else
            begin
              Argument.RegisterType := x64reg_FpuReg;
              Argument.Kind := x64atype_Register;
              Argument.Registers := [x64reg_Code0..x64reg_Code7];
              Inc(Index, 2);
            end;
          end;
        'X':
          if (GetLengthText - Index >= 2) and (UpCase(Text[Index + 1]) = 'M') and
            (UpCase(Text[Index + 2]) = 'M') then
          begin
            NeedKind := False;
            if (GetLengthText - Index >= 3) and (Text[Index + 3] in ['0'..'7']) then
            begin
              Argument.RegisterType := x64reg_Xmm;
              Argument.Kind := x64atype_Register;
              Include(Argument.Registers,
                x64_RegIndexToCode(Ord(Text[Index + 2]) - Ord('0')));
              Inc(Index, 4);
            end
            else
            begin
              Argument.RegisterType := x64reg_Xmm;
              Argument.Kind := x64atype_Register;
              Argument.Registers := [x64reg_Code0..x64reg_Code7];
              Inc(Index, 3);
            end;
          end;
        'D':
          if (GetLengthText - Index >= 1) and (UpCase(Text[Index + 1]) = 'R') then
          begin
            NeedKind := False;
            if (GetLengthText - Index >= 2) and (Text[Index + 2] in ['0'..'7']) then
            begin
              Argument.RegisterType := x64reg_dReg;
              Argument.Kind := x64atype_Register;
              Include(Argument.Registers,
                x64_RegIndexToCode(Ord(Text[Index + 2]) - Ord('0')));
              Inc(Index, 3);
            end
            else
            begin
              Argument.RegisterType := x64reg_dReg;
              Argument.Kind := x64atype_Register;
              Argument.Registers := [x64reg_Code0..x64reg_Code7];
              Inc(Index, 2);
            end;
          end;
        'M':
          begin
            if (GetLengthText - Index >= 1) and (UpCase(Text[Index + 1]) = 'M') then
            begin
              NeedKind := False;
              if (GetLengthText - Index >= 2) and (Text[Index + 2] in ['0'..'7']) then
              begin
                Argument.RegisterType := x64reg_Mmx;
                Argument.Kind := x64atype_Register;
                Include(Argument.Registers,
                  x64_RegIndexToCode(Ord(Text[Index + 2]) - Ord('0')));
                Inc(Index, 3);
              end
              else
              begin
                Argument.RegisterType := x64reg_Mmx;
                Argument.Kind := x64atype_Register;
                Argument.Registers := [x64reg_Code0..x64reg_Code7];
                Inc(Index, 2);
              end;
            end;
            if NeedKind then
            begin
            Argument.Kind := x64atype_Memory;
            Inc(Index);
            NeedKind := False;
            end;
          end;
        'G':
          if (GetLengthText - Index >= 1) and (UpCase(Text[Index + 1]) = 'R') then
          begin
            NeedKind := False;
            if (GetLengthText - Index >= 2) and (Text[Index + 2] in ['0'..'7']) then
            begin
              Argument.RegisterType := x64reg_Reg;
              Argument.Kind := x64atype_Register;
              Include(Argument.Registers,
                x64_RegIndexToCode(Ord(Text[Index + 2]) - Ord('0')));
              Inc(Index, 3);
            end
            else
            begin
              Argument.RegisterType := x64reg_Reg;
              Argument.Kind := x64atype_Register;
              Argument.Registers := [x64reg_Code0..x64reg_Code7];
              Inc(Index, 2);
            end;
          end;
        'C':
          if (GetLengthText - Index >= 1) and (Text[Index + 1] = '_') then
          begin
            Argument.Kind := x64atype_Immediate;
            Inc(Index);
            NeedKind := False;
          end;
      end;
      if NeedKind then
      begin
        if (GetLengthText - Index + 1 >= 3) then
        begin
          if SameText(Text, 'eax') then
          begin
            Include(Argument.Registers, x64reg_Code0);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'ecx') then
          begin
            Include(Argument.Registers, x64reg_Code1);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'edx') then
          begin
            Include(Argument.Registers, x64reg_Code2);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'ebx') then
          begin
            Include(Argument.Registers, x64reg_Code3);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'esp') then
          begin
            Include(Argument.Registers, x64reg_Code4);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'ebp') then
          begin
            Include(Argument.Registers, x64reg_Code5);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'esi') then
          begin
            Include(Argument.Registers, x64reg_Code6);
            NeedKind := False;
            Inc(Index, 3);
          end
          else if SameText(Text, 'edi') then
          begin
            Include(Argument.Registers, x64reg_Code7);
            NeedKind := False;
            Inc(Index, 3);
          end;
          if not NeedKind then
            Argument.SizeCode := x64size_32;
        end;
        if NeedKind then
          if GetLengthText - Index + 1 >= 2 then
          begin
            if SameText(Text, 'ax') then
            begin
              Include(Argument.Registers, x64reg_Code0);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'cx') then
            begin
              Include(Argument.Registers, x64reg_Code1);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'dx') then
            begin
              Include(Argument.Registers, x64reg_Code2);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'bx') then
            begin
              Include(Argument.Registers, x64reg_Code3);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'sp') then
            begin
              Include(Argument.Registers, x64reg_Code4);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'bp') then
            begin
              Include(Argument.Registers, x64reg_Code5);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'si') then
            begin
              Include(Argument.Registers, x64reg_Code6);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'di') then
            begin
              Include(Argument.Registers, x64reg_Code7);
              NeedKind := False;
              Inc(Index, 2);
            end;
            if not NeedKind then
              Argument.SizeCode := x64size_16;
          end;
        if NeedKind then
          if GetLengthText - Index + 1 >= 2 then
          begin
            if SameText(Text, 'al') then
            begin
              Include(Argument.Registers, x64reg_Code0);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'cl') then
            begin
              Include(Argument.Registers, x64reg_Code1);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'dl') then
            begin
              Include(Argument.Registers, x64reg_Code2);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'bl') then
            begin
              Include(Argument.Registers, x64reg_Code3);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'ah') then
            begin
              Include(Argument.Registers, x64reg_Code4);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'ch') then
            begin
              Include(Argument.Registers, x64reg_Code5);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'dh') then
            begin
              Include(Argument.Registers, x64reg_Code6);
              NeedKind := False;
              Inc(Index, 2);
            end
            else if SameText(Text, 'bh') then
            begin
              Include(Argument.Registers, x64reg_Code7);
              NeedKind := False;
              Inc(Index, 2);
            end;
            if not NeedKind then
              Argument.SizeCode := x64size_8;
          end;
        if not NeedKind then
        begin
          NeedSize := False;
          NeedDataType := False;
          Argument.Kind := x64atype_Register;
          Argument.RegisterType := x64reg_Reg;
        end;
      end;
      if not NeedKind then
        Continue;
    end;

    if NeedDataType then
    begin
      if Text[Index] = 'f' then
      begin
        Argument.DataType := x64dtype_Float;
        Inc(Index);
        NeedDataType := False;
      end
      else if Text[Index] = 'i' then
      begin
        Argument.DataType := x64dtype_Integer;
        Inc(Index);
        NeedDataType := False;
      end;
      if not NeedDataType then
      begin
        if NeedKind then
          Exit;
        Continue;
      end;
    end;
    if not NeedSize then
      Break;
    if Text[Index] = '_' then
    begin
      if GetLengthText - Index >= 2 then
      begin
        if (Text[Index + 1] = '1') and (Text[Index + 2] = '6') then
        begin
          Argument.SizeCode := x64size_16;
          NeedSize := False;
          Inc(Index, 3);
        end
        else if (Text[Index + 1] = '3') and (Text[Index + 2] = '2') then
        begin
          Argument.SizeCode := x64size_32;
          NeedSize := False;
          Inc(Index, 3);
        end
        else if (Text[Index + 1] = '6') and (Text[Index + 2] = '4') then
        begin
          Argument.SizeCode := x64size_64;
          NeedSize := False;
          Inc(Index, 3);
        end
        else if (Text[Index + 1] = '8') and (Text[Index + 2] = '0') then
        begin
          Argument.SizeCode := x64size_80;
          NeedSize := False;
          Inc(Index, 3);
        end;
      end;
      if NeedSize and (GetLengthText - Index >= 1) and (Text[Index + 1] = '8') then
      begin
        Argument.SizeCode := x64size_8;
        NeedSize := False;
        Inc(Index, 2);
      end;
      { The original compares the first suffix character in all three tests. }
      if NeedSize and (GetLengthText - Index >= 3) then
      begin
        if (Text[Index + 1] = '1') and (Text[Index + 1] = '2') and (Text[Index + 1] = '8') then
        begin
          Argument.SizeCode := x64size_128;
          NeedSize := False;
          Inc(Index, 4);
        end;
      end;
    end;
    if NeedSize then
      Break;
    NeedDataType := False;
    if NeedKind then
      Exit;
  end;
  if not NeedKind and (Index - 1 = GetLengthText) then
    Kind := ttKeyword;
end;
{ @end $5214D8 }

{ @routine $521D8C TX64_Token_Reset }
procedure TX64_Token.Reset;
begin
  Argument.Reset;
  Reserved := 0;
  inherited Reset;
end;
{ @end $521D8C }

{ @routine $521DA8 TX64_Token_Copy }
procedure TX64_Token.Copy(Source: TDSToken);
begin
  Argument := TX64_Token(Source).Argument;
  Reserved := TX64_Token(Source).Reserved;
  inherited Copy(Source);
end;
{ @end $521DA8 }

{ @routine $521DC8 TX64_Token_GetAsModRM }
function TX64_Token.GetAsModRM: TX64_ModRM_Type;
begin
  Result := x64modrm_TypeNone;
  if Kind = ttString then
  begin
    if SameText(Text, '/r') then
      Result := x64modrm_TypeR
    else if SameText(Text, '/+') then
      Result := x64modrm_TypeAdd
    else if SameText(Text, '/0') then
      Result := x64modrm_Type0
    else if SameText(Text, '/1') then
      Result := x64modrm_Type1
    else if SameText(Text, '/2') then
      Result := x64modrm_Type2
    else if SameText(Text, '/3') then
      Result := x64modrm_Type3
    else if SameText(Text, '/4') then
      Result := x64modrm_Type4
    else if SameText(Text, '/5') then
      Result := x64modrm_Type5
    else if SameText(Text, '/6') then
      Result := x64modrm_Type6
    else if SameText(Text, '/7') then
      Result := x64modrm_Type7;
  end;
end;
{ @end $521DC8 }

{ @routine $521F30 TX64_Token_GetArgument }
function TX64_Token.GetArgument: PX64_ArgInfo;
begin
  Result := @Argument;
end;
{ @end $521F30 }

function TX64_Token.GetAsRegCode(var Code: TX64_RegisterCode): Boolean;
var
  Candidate: TX64_RegisterCode;
begin
  Result := False;
  for Candidate := Low(Candidate) to High(Candidate) do
    if Candidate in Argument.Registers then
    begin
      if Result then
      begin
        Result := False;
        Exit;
      end;
      Code := Candidate;
      Result := True;
    end;
end;

{ @routine $521F34 TX64_Tokenizer_Initialize }
procedure TX64_Tokenizer.Initialize;
begin
  PriorToken := TX64_Token.Create;
  CurrentToken := TX64_Token.Create;
  NextToken := TX64_Token.Create;
  Previous := PriorToken;
  Current := CurrentToken;
  Lookahead := NextToken;
end;
{ @end $521F34 }

{ @routine $521F78 TX64_Tokenizer_InternalExecute }
procedure TX64_Tokenizer.InternalExecute;
begin
  inherited InternalExecute;
  if NextToken.Kind = ttName then
    NextToken.NameToToken;
end;
{ @end $521F78 }

// @unit-initialization $521FC4
// @unit-finalization $521F94
initialization
finalization
end.

unit x64_InstrStream;

interface

uses x64_Types, dsBase, x64_Argument, x64_Command, x64_Instruction, x64_Prefixes;

type
  TX64_InstrLink = object // @size $10
    Position: Integer; // @offset $00
    Kind: TX64_ArgumentState; // @offset $04
    SizeCode: TX64_Size; // @offset $05
    Target: TDSBaseObject; // @offset $08
    Value: Integer; // @offset $0C
  end;
  PX64_InstrLink = ^TX64_InstrLink;

  TX64_LabelLink = object // @size $0C
    Position: Integer; // @offset $00
    SizeCode: TX64_Size; // @offset $04
    Symbol: TDSBaseObject; // @offset $08
  end;
  PX64_LabelLink = ^TX64_LabelLink;

  TX64_InstrStream = class(TX64_Commands) // @size $50
  public
    Buffer: Pointer; // @offset $10
    Capacity: Integer; // @offset $14
    ByteCount: Integer; // @offset $18
    Links: array of TX64_InstrLink; // @offset $1C
    LinkCount: Integer; // @offset $20
    Labels: array of TX64_LabelLink; // @offset $24
    LabelCount: Integer; // @offset $28
    Instruction: TX64_Instruction; // @offset $2C
    constructor Create; virtual; // @addr $52D984 @slot $00
    destructor Destroy; override; // @addr $52D9B4
    procedure SetCapacity(Value: Integer); // @addr $52DFE4
    function WriteByte(Value: Byte): Boolean; // @addr $52E2C0
    function AddInstrLink(AKind: TX64_ArgumentState; ASizeCode: TX64_Size; ATarget: TDSBaseObject; AValue: Integer): Boolean; // @addr $52E378
    function SetLabel(ASymbol: TDSLabel): Boolean; // @addr $52E3E4
    function Pack: Boolean; // @addr $52DE34
    function ProcessVariables: Boolean; // @addr $52E454
    function AddInstruction: Boolean; // @addr $52E02C
    function ProcessCommand(var Item: TX64_Command): Boolean; // @addr $52DA48
    function ReleaseStream(var Bytes: PX64_StreamBytes; var Size: Integer): Boolean; // @addr $52E2F0
  end;

implementation

uses dsProgram, x64_Immediate, x64_Memory, x64_ModRM, x64_Registers, x64_SIB, SysUtils;

{ @routine $52D984 TX64_InstrStream_Create }
constructor TX64_InstrStream.Create;
begin
  Buffer := nil;
  Capacity := 0;
  ByteCount := 0;
end;
{ @end $52D984 }

{ @routine $52D9B4 TX64_InstrStream_Destroy }
destructor TX64_InstrStream.Destroy;
begin
  if Buffer <> nil then
    ReallocCode(Buffer, 0, Capacity);
  ByteCount := 0;
  Capacity := 0;
  Buffer := nil;
  inherited Destroy;
end;
{ @end $52D9B4 }

{ @routine $52DA48 TX64_InstrStream_ProcessCommand }
function TX64_InstrStream.ProcessCommand(var Item: TX64_Command): Boolean;
var
  RegOperand, AddressOperand, MemoryOperand, ImmediateOperand: PX64_Argument;

  // @nested $52D9FC CorrectArgument
  procedure CorrectArgument(var Operand: TX64_Argument); // @addr $52D9FC
  begin
    if Operand.Kind = x64atype_Memory then
      if (Operand.Memory.Index.RegisterType <> x64reg_None) and (Operand.Memory.Scale = x64mem_Scale1) and (Operand.Memory.Base.RegisterType = x64reg_None) then
      begin
        Operand.Memory.Base := Operand.Memory.Index;
        Operand.Memory.Index.Reset;
        Operand.Memory.Scale := x64mem_Scale0;
      end
      else if (Operand.Memory.Index.RegisterType <> x64reg_None) and (Operand.Memory.Scale = x64mem_Scale0) then
      begin
        Operand.Memory.Index.Reset;
        Operand.Memory.Scale := x64mem_Scale0;
      end;
  end;
begin
  Result := False;
  Instruction.Reset;
  CorrectArgument(Item.First);
  CorrectArgument(Item.Second);
  if Item.Kind = x64cstate_BlockBegin then
  begin
    Result := True;
    Exit;
  end;
  if Item.Kind = x64cstate_BlockEnd then
  begin
    Result := True;
    Exit;
  end;
  if Item.Mnemonic = nil then
  begin
    if (Item.Kind = x64cstate_Label) and (IsLabel(Item.First.Value) or
      IsProgram(Item.First.Value)) then
      Result := SetLabel(TDSLabel(Item.First.Value))
    else
      Result := True;
    Exit;
  end;
  RegOperand := nil;
  AddressOperand := nil;
  MemoryOperand := nil;
  ImmediateOperand := nil;
  if Item.Mnemonic.ModRM in [x64modrm_Type0..x64modrm_Type7] then
  begin
    if (Item.First.Kind = x64atype_Memory) and not (Item.Second.Kind in [x64atype_Register, x64atype_Memory]) then
    begin
      AddressOperand := @Item.First;
      MemoryOperand := @Item.First;
    end
    else if (Item.First.Kind = x64atype_Register) and not (Item.Second.Kind in [x64atype_Register, x64atype_Memory]) then
      AddressOperand := @Item.First;
    if Item.Second.Kind = x64atype_Immediate then
      ImmediateOperand := @Item.Second;
  end
  else if Item.Mnemonic.ModRM = x64modrm_TypeR then
  begin
    if (Item.First.Kind = x64atype_Memory) and (Item.Second.Kind = x64atype_Register) then
    begin
      RegOperand := @Item.Second;
      AddressOperand := @Item.First;
      MemoryOperand := @Item.First;
    end
    else if (Item.First.Kind = x64atype_Register) and (Item.Second.Kind in [x64atype_Register, x64atype_Memory]) then
    begin
      RegOperand := @Item.First;
      AddressOperand := @Item.Second;
      if Item.Second.Kind = x64atype_Memory then
        MemoryOperand := @Item.Second;
    end;
  end
  else if Item.Mnemonic.ModRM = x64modrm_TypeAdd then
  begin
    if (Item.First.Kind = x64atype_Register) and not (Item.Second.Kind in [x64atype_Register, x64atype_Memory]) then
    begin
      RegOperand := @Item.First;
      AddressOperand := nil;
    end;
    if Item.Second.Kind = x64atype_Immediate then
      ImmediateOperand := @Item.Second;
  end
  else
  begin
    if (Item.First.Kind = x64atype_Memory) and (Item.Second.Kind <> x64atype_Memory) then
      MemoryOperand := @Item.First
    else if (Item.Second.Kind = x64atype_Memory) and (Item.First.Kind <> x64atype_Memory) then
      MemoryOperand := @Item.Second;
    if (Item.First.Kind = x64atype_Immediate) and (Item.Second.Kind <> x64atype_Immediate) then
      ImmediateOperand := @Item.First
    else if (Item.Second.Kind = x64atype_Immediate) and (Item.First.Kind <> x64atype_Immediate) then
      ImmediateOperand := @Item.Second;
  end;
  Instruction.Prefixes := Item.Mnemonic.Prefixes;
  if Instruction.Prefixes <> [] then
    Include(Instruction.Parts, x64ic_Prefixes);
  if Item.Mnemonic.EscapeByte <> 0 then
  begin
    Instruction.EscapeByte := Item.Mnemonic.EscapeByte;
    Include(Instruction.Parts, x64ic_OpcodeEx);
  end;
  Instruction.Opcode := Item.Mnemonic.Opcode;
  Include(Instruction.Parts, x64ic_Opcode);
  if ImmediateOperand <> nil then
    if ImmediateOperand^.SizeCode <= x64size_8 then
      Include(Instruction.Parts, x64ic_Immediate8)
    else if ImmediateOperand^.SizeCode <= x64size_16 then
      Include(Instruction.Parts, x64ic_Immediate16)
    else
      Include(Instruction.Parts, x64ic_Immediate32);
  if Item.Mnemonic.ModRM in [x64modrm_Type0..x64modrm_TypeR] then
  begin
    if Item.Mnemonic.ModRM = x64modrm_TypeR then
    begin
      if (RegOperand = nil) or (AddressOperand = nil) then
        Exit;
      Instruction.ModRM.RegisterCode := RegOperand^.Reg.Code;
    end
    else
    begin
      if (RegOperand <> nil) or (AddressOperand = nil) then
        Exit;
      Instruction.ModRM.RegisterCode := x64_RegIndexToCode(Ord(Item.Mnemonic.ModRM) - Ord(x64modrm_Type0));
    end;
    Include(Instruction.Parts, x64ic_ModRm);
    if MemoryOperand = nil then
    begin
      Instruction.ModRM.AddressCode := AddressOperand^.Reg.Code;
      Instruction.ModRM.Mode := x64modrm_Mod3;
    end
    else
    begin
      if (AddressOperand^.Memory.Index.RegisterType <> x64reg_None) or
        ((AddressOperand^.Memory.Base.RegisterType <> x64reg_None) and (AddressOperand^.Memory.Base.Code = x64reg_Code4)) then
        Include(Instruction.Parts, x64ic_SIB);
      if AddressOperand^.Memory.Base.RegisterType = x64reg_None then
      begin
        Instruction.ModRM.AddressCode := x64reg_Code5;
        Instruction.ModRM.Mode := x64modrm_Mod0;
        Include(Instruction.Parts, x64ic_Displacement32);
      end
      else if AddressOperand^.Memory.Base.Code = x64reg_Code5 then
      begin
        Instruction.ModRM.AddressCode := x64reg_Code5;
        if AddressOperand^.Memory.Displacement.MinSize(True) <= x64size_8 then
        begin
          Instruction.ModRM.Mode := x64modrm_Mod1;
          Include(Instruction.Parts, x64ic_Displacement8);
        end
        else
        begin
          Instruction.ModRM.Mode := x64modrm_Mod2;
          Include(Instruction.Parts, x64ic_Displacement32);
        end;
      end
      else
      begin
        Instruction.ModRM.AddressCode := AddressOperand^.Memory.Base.Code;
        case AddressOperand^.Memory.Displacement.MinSize(True) of
          x64size_0: Instruction.ModRM.Mode := x64modrm_Mod0;
          x64size_8:
            begin
              Instruction.ModRM.Mode := x64modrm_Mod1;
              Include(Instruction.Parts, x64ic_Displacement8);
            end;
          x64size_16, x64size_32:
            begin
              Instruction.ModRM.Mode := x64modrm_Mod2;
              Include(Instruction.Parts, x64ic_Displacement32);
            end;
        else
          Exit;
        end;
      end;
    end;
  end
  else if Item.Mnemonic.ModRM = x64modrm_TypeAdd then
  begin
    if (RegOperand = nil) or (AddressOperand <> nil) then
      Exit;
    Instruction.Opcode := Instruction.Opcode + x64_RegCodeToIndex(RegOperand^.Reg.Code);
  end;
  if x64ic_SIB in Instruction.Parts then
  begin
    Instruction.SIB.Base := MemoryOperand^.Memory.Base.Code;
    if (MemoryOperand^.Memory.Index.RegisterType = x64reg_None) or (MemoryOperand^.Memory.Scale = x64mem_Scale0) then
      Instruction.SIB.Index := x64reg_Code4
    else
    begin
      Instruction.SIB.Index := MemoryOperand^.Memory.Index.Code;
      Instruction.SIB.Scale := x64_SIBIndexToScale(x64_MemScaleToIndex(MemoryOperand^.Memory.Scale));
    end;
  end;
  if [x64ic_Displacement8..x64ic_Displacement32] * Instruction.Parts <> [] then
  begin
    Instruction.Displacement := MemoryOperand^.Memory.Displacement;
    if MemoryOperand^.ValueKind <> x64astate_None then
    begin
      Instruction.DisplacementLinkValue := MemoryOperand^.Value;
      Instruction.DisplacementLinkKind := MemoryOperand^.ValueKind;
    end;
  end;
  if [x64ic_Immediate8..x64ic_Immediate32] * Instruction.Parts <> [] then
  begin
    Instruction.Immediate := ImmediateOperand^.Immediate;
    if ImmediateOperand^.ValueKind <> x64astate_None then
    begin
      Instruction.ImmediateLinkValue := ImmediateOperand^.Value;
      Instruction.ImmediateLinkKind := ImmediateOperand^.ValueKind;
    end;
  end;
  Result := AddInstruction;
end;
{ @end $52DA48 }

{ @routine $52DE34 TX64_InstrStream_Pack }
function TX64_InstrStream.Pack: Boolean;
var
  Index: Integer;
  LabelLink: PX64_LabelLink;
  Link: PX64_InstrLink;
  Value: Integer;
begin
  Result := False;
  SetCapacity(ByteCount);
  for Index := LabelCount - 1 downto 0 do
  begin
    LabelLink := @Labels[Index];
    if not LabelLink.Symbol.SetAddress(TDSAddress(PAnsiChar(Buffer) + LabelLink.Position)) then
      Exit;
  end;
  for Index := LinkCount - 1 downto 0 do
  begin
    Link := @Links[Index];
    if Link.Kind in [x64astate_AddressRelative, x64astate_AddressAbsolute] then
    begin
      if Link.Position + x64_SizeToBytes(Link.SizeCode) > ByteCount then
        Exit;
      if (Link.Target = nil) or not (dsoAddressClose in Link.Target.Flags) then
        Exit;
      if Link.Kind = x64astate_AddressRelative then
        Value := Integer(TDSAddress(Link.Target.Address) - TDSAddress(PAnsiChar(Buffer) + Link.Position) - x64_SizeToBytes(Link.SizeCode))
      else
        Value := Integer(TDSAddress(Link.Target.Address));
      if Link.SizeCode >= x64size_8 then
        PByteArray(Buffer)^[Link.Position] := Byte(Value and $FF);
      if Link.SizeCode >= x64size_16 then
        PByteArray(Buffer)^[Link.Position + 1] := Byte((Value shr 8) and $FF);
      if Link.SizeCode >= x64size_32 then
      begin
        PByteArray(Buffer)^[Link.Position + 2] := Byte((Value shr 16) and $FF);
        PByteArray(Buffer)^[Link.Position + 3] := Byte((Value shr 24) and $FF);
      end;
      Continue;
    end;
    if Link.Kind in [x64astate_ImmToRelative] then
    begin
      if Link.Position + x64_SizeToBytes(Link.SizeCode) > ByteCount then
        Exit;
      Value := Integer(TDSAddress(Link.Value) - TDSAddress(PAnsiChar(Buffer) + Link.Position) - x64_SizeToBytes(Link.SizeCode));
      if Link.SizeCode >= x64size_8 then
        PByteArray(Buffer)^[Link.Position] := Byte(Value and $FF);
      if Link.SizeCode >= x64size_16 then
        PByteArray(Buffer)^[Link.Position + 1] := Byte((Value shr 8) and $FF);
      if Link.SizeCode >= x64size_32 then
      begin
        PByteArray(Buffer)^[Link.Position + 2] := Byte((Value shr 16) and $FF);
        PByteArray(Buffer)^[Link.Position + 3] := Byte((Value shr 24) and $FF);
      end;
    end;
  end;
  Result := True;
end;
{ @end $52DE34 }

{ @routine $52DFE4 TX64_InstrStream_SetCapacity }
procedure TX64_InstrStream.SetCapacity(Value: Integer);
begin
  if Value > ByteCount then
    try
      {$IFDEF LINUX}
      ReallocCode(Buffer, GetAlignSize(Value), Capacity);
      Capacity := GetAlignSize(Value);
      {$ELSE}
      ReallocCode(Buffer, Value, Capacity);
      Capacity := Value;
      {$ENDIF}
    except
    end;
end;
{ @end $52DFE4 }

{ @routine $52E02C TX64_InstrStream_AddInstruction }
function TX64_InstrStream.AddInstruction: Boolean;
var
  Prefixes: TX64_Prefixes;
begin
  Result := False;
  if x64ic_Prefixes in Instruction.Parts then
  begin
    Prefixes := Instruction.Prefixes;
    if x64pref_OperSize in Prefixes then
    begin
      WriteByte($66);
      Exclude(Prefixes, x64pref_OperSize);
    end;
    if x64pref_AddrSize in Prefixes then
    begin
      WriteByte($67);
      Exclude(Prefixes, x64pref_AddrSize);
    end;
    if Prefixes <> [] then
      ; // The encoder emits the address-size and operand-size overrides.
  end;
  if (x64ic_OpcodeEx in Instruction.Parts) and not WriteByte(Instruction.EscapeByte) then
    Exit;
  if (x64ic_Opcode in Instruction.Parts) and not WriteByte(Instruction.Opcode) then
    Exit;
  if (x64ic_ModRm in Instruction.Parts) and not WriteByte(Instruction.ModRM.AsByte) then
    Exit;
  if (x64ic_SIB in Instruction.Parts) and not WriteByte(Instruction.SIB.AsByte) then
    Exit;
  if x64ic_Displacement32 in Instruction.Parts then
  begin
    if Instruction.DisplacementLinkKind <> x64astate_None then
      AddInstrLink(Instruction.DisplacementLinkKind, x64size_32, TDSBaseObject(Instruction.DisplacementLinkValue),
        Instruction.Displacement.GetSignedValue);
    if not WriteByte(Instruction.Displacement.Bytes[0]) or not WriteByte(Instruction.Displacement.Bytes[1]) or
      not WriteByte(Instruction.Displacement.Bytes[2]) or not WriteByte(Instruction.Displacement.Bytes[3]) then
      Exit;
  end
  else if x64ic_Displacement16 in Instruction.Parts then
  begin
    if Instruction.DisplacementLinkKind <> x64astate_None then
      AddInstrLink(Instruction.DisplacementLinkKind, x64size_16, TDSBaseObject(Instruction.DisplacementLinkValue),
        Instruction.Displacement.GetSignedValue);
    if not WriteByte(Instruction.Displacement.Bytes[0]) or not WriteByte(Instruction.Displacement.Bytes[1]) then
      Exit;
  end
  else if x64ic_Displacement8 in Instruction.Parts then
  begin
    if Instruction.DisplacementLinkKind <> x64astate_None then
      AddInstrLink(Instruction.DisplacementLinkKind, x64size_8, TDSBaseObject(Instruction.DisplacementLinkValue),
        Instruction.Displacement.GetSignedValue);
    if not WriteByte(Instruction.Displacement.Bytes[0]) then
      Exit;
  end;
  if x64ic_Immediate32 in Instruction.Parts then
  begin
    if Instruction.ImmediateLinkKind <> x64astate_None then
      AddInstrLink(Instruction.ImmediateLinkKind, x64size_32, TDSBaseObject(Instruction.ImmediateLinkValue), Instruction.Immediate.GetSignedValue);
    if not WriteByte(Instruction.Immediate.Bytes[0]) or not WriteByte(Instruction.Immediate.Bytes[1]) or
      not WriteByte(Instruction.Immediate.Bytes[2]) or not WriteByte(Instruction.Immediate.Bytes[3]) then
      Exit;
  end
  else if x64ic_Immediate16 in Instruction.Parts then
  begin
    if Instruction.ImmediateLinkKind <> x64astate_None then
      AddInstrLink(Instruction.ImmediateLinkKind, x64size_16, TDSBaseObject(Instruction.ImmediateLinkValue), Instruction.Immediate.GetSignedValue);
    if not WriteByte(Instruction.Immediate.Bytes[0]) or not WriteByte(Instruction.Immediate.Bytes[1]) then
      Exit;
  end
  else if x64ic_Immediate8 in Instruction.Parts then
  begin
    if Instruction.ImmediateLinkKind <> x64astate_None then
      AddInstrLink(Instruction.ImmediateLinkKind, x64size_8, TDSBaseObject(Instruction.ImmediateLinkValue), Instruction.Immediate.GetSignedValue);
    if not WriteByte(Instruction.Immediate.Bytes[0]) then
      Exit;
  end;
  Result := True;
end;
{ @end $52E02C }

{ @routine $52E2C0 TX64_InstrStream_WriteByte }
function TX64_InstrStream.WriteByte(Value: Byte): Boolean;
begin
  if ByteCount >= Capacity then
    SetCapacity(ByteCount + 1024);
  PByteArray(Buffer)^[ByteCount] := Value;
  ByteCount := ByteCount + 1;
  Result := True;
end;
{ @end $52E2C0 }

{ @routine $52E2F0 TX64_InstrStream_ReleaseStream }
function TX64_InstrStream.ReleaseStream(var Bytes: PX64_StreamBytes; var Size: Integer): Boolean;
var
  Index: Integer;
begin
  Result := False;
  if not ProcessVariables then
    Exit;
  for Index := 0 to Count - 1 do
    if not ProcessCommand(Items[Index]) then
      Exit;
  if Pack then
  begin
    Instruction.Reset;
    Bytes := Buffer;
    Size := Capacity;
    Buffer := nil;
    LabelCount := 0;
    LinkCount := 0;
    Capacity := 0;
    ByteCount := 0;
    Result := True;
  end;
end;
{ @end $52E2F0 }

{ @routine $52E378 TX64_InstrStream_AddInstrLink }
function TX64_InstrStream.AddInstrLink(AKind: TX64_ArgumentState; ASizeCode: TX64_Size; ATarget: TDSBaseObject; AValue: Integer): Boolean;
var
  Link: PX64_InstrLink;
begin
  if High(Links) <= LinkCount then
    SetLength(Links, LinkCount + 1024);
  Link := @Links[LinkCount];
  Link^.Position := ByteCount;
  Link^.Kind := AKind;
  Link^.SizeCode := ASizeCode;
  Link^.Target := ATarget;
  Link^.Value := AValue;
  LinkCount := LinkCount + 1;
  Result := True;
end;
{ @end $52E378 }

{ @routine $52E3E4 TX64_InstrStream_SetLabel }
function TX64_InstrStream.SetLabel(ASymbol: TDSLabel): Boolean;
var
  Last, Index: Integer;
begin
  Result := False;
  if IsLabel(ASymbol) or IsProgram(ASymbol) then
  begin
    Last := High(Labels);
    Index := LabelCount;
    if Index >= Last then
      SetLength(Labels, Index + 1024);
    with Labels[LabelCount] do
    begin
      Position := ByteCount;
      SizeCode := x64size_32;
      Symbol := ASymbol;
    end;
    Inc(LabelCount);
    Result := True;
  end;
end;
{ @end $52E3E4 }

{ @routine $52E454 TX64_InstrStream_ProcessVariables }
function TX64_InstrStream.ProcessVariables: Boolean;
var
  Index, Side, Value: Integer;
  Item: ^TX64_Command;
  Operand: PX64_Argument;
begin
  Result := False;
  for Index := Count - 1 downto 0 do
  begin
    Item := @Items[Index];
    Operand := @Item^.First;
    for Side := 0 to 1 do
    begin
      if Operand^.ValueKind in [x64astate_Size, x64astate_SizeScale, x64astate_SizeAdd] then
      begin
        if not (dsoSizeClose in Operand^.Value.Flags) then
          Exit;
        if Operand^.ValueKind = x64astate_SizeScale then
          Value := Operand^.Value.GetSize * Operand^.Immediate.GetSignedValue
        else if Operand^.ValueKind = x64astate_SizeAdd then
          Value := Operand^.Value.GetSize + Operand^.Immediate.GetSignedValue
        else
          Value := Operand^.Value.GetSize;
        Operand^.Immediate.SetSignedValue(Value);
        Operand^.ValueKind := x64astate_None;
      end
      else if Operand^.ValueKind in [x64astate_ProgramStackVarsSize, x64astate_ProgramStackArgsSize] then
      begin
        if not (Operand^.Value is TDSProgram) then
          Exit;
        if not (dsoSizeClose in Operand^.Value.Flags) then
          Exit;
        if Operand^.ValueKind = x64astate_ProgramStackVarsSize then
          Value := TDSProgram(Operand^.Value).VariablesSize
        else
          Value := TDSProgram(Operand^.Value).ArgumentsSize;
        Operand^.Immediate.SetSignedValue(Value);
        Operand^.ValueKind := x64astate_None;
      end
      else if Operand^.ValueKind = x64astate_AddressVariable then
      begin
        if not IsVariable(Operand^.Value) then
          Exit;
        if not (dsoAddressClose in Operand^.Value.Flags) then
          Exit;
        if Operand^.Kind = x64atype_Memory then
          Value := Integer(TDSAddress(Operand^.Value.Address)) + Operand^.Memory.Displacement.GetSignedValue
        else
          Value := Integer(TDSAddress(Operand^.Value.Address)) + Operand^.Immediate.GetSignedValue;
        if Operand^.Kind = x64atype_Memory then
          Operand^.Memory.Displacement.SetSignedValue(Value)
        else
          Operand^.Immediate.SetSignedValue(Value);
        Operand^.ValueKind := x64astate_None;
      end;
      Operand := @Item^.Second;
    end;
  end;
  Result := True;
end;
{ @end $52E454 }

// @unit-initialization $52E5F4
// @unit-finalization $52E5C4
initialization
finalization
end.

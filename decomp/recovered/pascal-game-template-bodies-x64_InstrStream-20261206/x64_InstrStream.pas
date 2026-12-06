unit x64_InstrStream;
{ Source revision (wave 14 TAILS14): the instruction stream's fixup and code-symbol recorders in their real unit
  x64_InstrStream (RTTI unit name of the stream's InitTable records `.4`/`.5`). Field offsets are the native ones:
  code buffer +10..+1B, fixups +1C/+20, code symbols +24/+28, encoder state +2C..+4F (instance size $50). The code
  buffer and the fixup element are inline records: each takes one anonymous number, so the fixup array is `.4` and
  the code-symbol array `.5`, as in the native image (DCC32 7.0 numbering oracle; coordinator decision: an inline
  record consuming an anonymous ordinal extends Q-ANONM-1). Record, field and method names without RTTI are
  descriptive (the accepted tx64-linker / script-diagnostics views); symbols are objects of undeclared classes (B2). }
interface
uses x64_Command, dsBase;
{$A8}{$R-}{$Q-}
type
 TX64_ModRM = packed record Mode, Reg, RM: Byte; end;
 TX64_SIB = packed record Scale, Index, Base: Byte; end;
 TX64_Scalar = packed record
  case Byte of
   0: (Value: Integer);
   1: (Bytes: array[0..3] of Byte);
 end;
 TX64_EncodingState = record
  Prefixes: set of 0..15;
  PrefixByte, Opcode: Byte;
  ModRM: TX64_ModRM;
  SIB: TX64_SIB;
  Displacement, Immediate: TX64_Scalar;
  Flags: set of 0..15;
  DisplacementFixup: Byte;
  DisplacementSymbol: Pointer;
  ImmediateFixup: Byte;
  ImmediateSymbol: Pointer;
 end;
 TX64_CodeSymbol = record
  Offset: Integer;
  Width: Byte;
  Symbol: TObject;
 end;
 TX64_InstrStream = class(TX64_Commands)
  FCode: record
   Buffer: PByte;
   Size, Position: Integer;
  end;
  FFixups: array of record
   Offset: Integer;
   Kind, Width: Byte;
   Symbol: TObject;
   Target: Pointer;
  end;
  FFixupCount: Integer;
  FSymbols: array of TX64_CodeSymbol;
  FSymbolCount: Integer;
  FState: TX64_EncodingState;
  function RecordFixup(AKind, AWidth: Byte; ASymbol: TObject; ATarget: Pointer): Boolean;
  function RecordSymbol(ASymbol: TObject): Boolean;
 end;
implementation
function TX64_InstrStream.RecordFixup(AKind, AWidth: Byte; ASymbol: TObject; ATarget: Pointer): Boolean;
begin
 if High(FFixups) <= FFixupCount then SetLength(FFixups, FFixupCount + $400);
 with FFixups[FFixupCount] do begin
  Offset := FCode.Position; Kind := AKind; Width := AWidth;
  Symbol := ASymbol; Target := ATarget;
 end;
 Inc(FFixupCount); Result := True;
end;
function TX64_InstrStream.RecordSymbol(ASymbol: TObject): Boolean;
begin
 Result := False;
 if not (dep_0051F238(ASymbol) or dep_0051F3AC(ASymbol)) then Exit;
 if High(FSymbols) <= FSymbolCount then SetLength(FSymbols, FSymbolCount + $400);
 with FSymbols[FSymbolCount] do begin
  Offset := FCode.Position; Width := 3; Symbol := ASymbol;
 end;
 Inc(FSymbolCount); Result := True;
end;
end.

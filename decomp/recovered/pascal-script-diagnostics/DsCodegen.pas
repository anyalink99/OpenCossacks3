unit DsCodegen;
interface
uses SysUtils, DsLocations;
{$A8}{$R-}{$Q-}
type
 TRegister = packed record Kind, Index: Byte; end;
 TImmediate = packed record Value: Integer; Tail: array[0..2] of Byte; end;
 TMemory = packed record Base, Index: TRegister; Scale: Byte; Displacement: Integer; end;
 TArgument = packed object
   Kind, Width: Byte; Reg: TRegister; Memory: TMemory; Immediate: TImmediate;
   Symbol: Pointer; Fixup: Byte;
   procedure ResetNative(NewKind: Byte);
 end;
 TCommand = packed object
   Left, Right: TArgument; Native32: Word; Instruction: Pointer; Kind: Byte;
 end;
 PCommands = ^TCommands;
 TCommands = array[0..$FFFFFF] of TCommand;
 TCodeSymbol = packed record
   Offset: Integer;
   Width: Byte;
   Native05: array[0..2] of Byte;
   Target: TScriptSymbolView;
 end;
 TCodeSymbols = array of TCodeSymbol;
 TCommandStreamView = class
   Commands: PCommands;
   Count, Capacity: Integer;
   function EmitDebugPointNative(const Prog: TProgramView; const Skip: Boolean; Line, Column: Integer): Boolean;
 end;
 TLinkerProgramView = class(TCommandStreamView)
   ProgramObject: TProgramView;
 end;
 TCompilerView = class
   Native04: array[0..$B] of Byte;
   Options: Cardinal;
   Native14, Linker: Pointer;
   CurrentLink: TLinkerProgramView;
   Output: TCommandStreamView;
   function CurrentObject: TProgramView;
   function CurrentProgramNative: TProgramView;
   function HasProgram: Boolean;
   function EmitLocation(Skip: Boolean; Line, Column: Integer): Boolean;
 end;
 TInstructionStreamView = class(TCommandStreamView)
   Buffer: PByte;
   BufferSize, Position: Integer;
   Fixups: Pointer; FixupCount: Integer;
   Symbols: TCodeSymbols; SymbolCount: Integer;
   State: array[0..35] of Byte;
   constructor CreateNative;
   procedure GrowNative(Size: Integer);
   function ResolveNative: Boolean;
   function EncodeNative(const Command: TCommand): Boolean;
   function RelocateNative: Boolean;
   function EmitByte(Value: Byte): Boolean;
   function Finish(var Code: Pointer; var Size: Integer): Boolean;
   function RecordSymbol(Symbol: TScriptSymbolView): Boolean;
 end;
 TLinkerView = class
   Programs, Native08: Pointer;
   RootProgram: TProgramView;
   function Link: Boolean;
   function PrepareSymbolsNative(Stream: TInstructionStreamView): Boolean;
   function PrepareCodeNative(Stream: TInstructionStreamView): Boolean;
   function AssignFrameOffsetsNative: Boolean;
   function FinalizeProgramsNative(Stream: TInstructionStreamView): Boolean;
   procedure ResetProgramsNative;
 end;
 procedure SetImmediate(var Value: TImmediate; Number: Integer);
 procedure ClearArgument(var Arg: TArgument; Kind: Byte);
 procedure ClearCommand(var Command: TCommand);
 procedure ClearRegisterNative(var Value: TRegister);
 procedure ClearMemoryNative(var Value: TMemory);
 procedure ClearImmediateNative(var Value: TImmediate);
 procedure ClearStreamStateNative(var State);
 function IsProgramSymbolNative(Symbol: TScriptSymbolView): Boolean;
 function IsLabelSymbolNative(Symbol: TScriptSymbolView): Boolean;
implementation
function TInstructionStreamView.RecordSymbol(Symbol: TScriptSymbolView): Boolean;
begin
 Result := False;
 if not (IsProgramSymbolNative(Symbol) or IsLabelSymbolNative(Symbol)) then Exit;
 if High(Symbols) <= SymbolCount then SetLength(Symbols,SymbolCount+$400);
 with Symbols[SymbolCount] do begin
   Offset := Position; Width := 3; Target := Symbol;
 end;
 Inc(SymbolCount); Result := True;
end;
function IsProgramSymbolNative(Symbol: TScriptSymbolView): Boolean;
begin raise Exception.Create('native program symbol predicate'); end;
function IsLabelSymbolNative(Symbol: TScriptSymbolView): Boolean;
begin raise Exception.Create('native label symbol predicate'); end;
function TLinkerView.Link: Boolean;
var Stream: TInstructionStreamView; Code: Pointer; Size: Integer;
begin
 Result := False;
 Stream := TInstructionStreamView.CreateNative;
 try
   if RootProgram <> nil then begin
     Result := PrepareSymbolsNative(Stream);
     if Result then Result := PrepareCodeNative(Stream);
     if Result then Result := AssignFrameOffsetsNative;
     if Result then Result := FinalizeProgramsNative(Stream);
     if Result then begin
       Code := nil;
       Result := Stream.Finish(Code,Size);
       if not Result then ResetProgramsNative
       else RootProgram.InstallCodeNative(Code,Size);
     end;
   end;
 finally Stream.Free; end;
end;
constructor TInstructionStreamView.CreateNative; begin raise Exception.Create('native stream constructor'); end;
function TLinkerView.PrepareSymbolsNative(Stream: TInstructionStreamView): Boolean; begin raise Exception.Create('native symbols'); end;
function TLinkerView.PrepareCodeNative(Stream: TInstructionStreamView): Boolean; begin raise Exception.Create('native code'); end;
function TLinkerView.AssignFrameOffsetsNative: Boolean; begin raise Exception.Create('native offsets'); end;
function TLinkerView.FinalizeProgramsNative(Stream: TInstructionStreamView): Boolean; begin raise Exception.Create('native programs'); end;
procedure TLinkerView.ResetProgramsNative; begin raise Exception.Create('native reset'); end;
{$W+}
procedure SetImmediate(var Value: TImmediate; Number: Integer);
var Bits: Integer absolute Number;
begin Value.Value := Bits; end;
{$W-}
procedure ClearArgument(var Arg: TArgument; Kind: Byte);
begin
 Arg.Kind := Kind; Arg.Width := 0; Arg.Symbol := nil; Arg.Fixup := 0;
 ClearRegisterNative(Arg.Reg); ClearMemoryNative(Arg.Memory); ClearImmediateNative(Arg.Immediate);
end;
procedure ClearCommand(var Command: TCommand);
begin
 Command.Left.ResetNative(0); Command.Right.ResetNative(0);
 Command.Instruction := nil; Command.Kind := 0;
end;
function TCompilerView.CurrentObject: TProgramView;
begin
 if CurrentLink = nil then Result := nil else Result := CurrentLink.ProgramObject;
end;
function TCompilerView.HasProgram: Boolean;
begin Result := (CurrentProgramNative <> nil) and (Output <> nil); end;
function TCompilerView.EmitLocation(Skip: Boolean; Line, Column: Integer): Boolean;
begin
 if Options and $40 <> 0 then begin
   Result := False;
   if HasProgram then Result := Output.EmitDebugPointNative(CurrentProgramNative,Skip,Line,Column);
 end else begin
   Result := False;
   if HasProgram then
     if Skip then Result := Output.EmitDebugPointNative(CurrentProgramNative,Skip,Line,Column)
     else Result := True;
 end;
end;
function TCommandStreamView.EmitDebugPointNative(const Prog: TProgramView; const Skip: Boolean; Line, Column: Integer): Boolean;
begin raise Exception.Create('Uninstalled native location emitter'); end;

function TInstructionStreamView.EmitByte(Value: Byte): Boolean;
begin
 if Position >= BufferSize then GrowNative(Position+$400);
 PByte(Cardinal(Buffer)+Cardinal(Position))^ := Value; Inc(Position); Result := True;
end;
function TInstructionStreamView.Finish(var Code: Pointer; var Size: Integer): Boolean;
var I: Integer;
begin
 Result := False;
 if not ResolveNative then Exit;
 for I := 0 to Count-1 do if not EncodeNative(Commands^[I]) then Exit;
 if not RelocateNative then Exit;
 ClearStreamStateNative(State);
 Code := Buffer; Size := BufferSize; Buffer := nil;
 SymbolCount := 0; FixupCount := 0; BufferSize := 0; Position := 0; Result := True;
end;
{ Compiler anchors below are never installed or credited. Native ABI contracts
  are pinned independently by the verifier. }
procedure TArgument.ResetNative(NewKind: Byte); begin raise Exception.Create('native argument reset'); end;
procedure ClearRegisterNative(var Value: TRegister); begin raise Exception.Create('native register'); end;
procedure ClearMemoryNative(var Value: TMemory); begin raise Exception.Create('native memory'); end;
procedure ClearImmediateNative(var Value: TImmediate); begin raise Exception.Create('native immediate'); end;
procedure ClearStreamStateNative(var State); begin raise Exception.Create('native state'); end;
function TCompilerView.CurrentProgramNative: TProgramView;
begin raise Exception.Create('native program type check'); end;
procedure TInstructionStreamView.GrowNative(Size: Integer); begin raise Exception.Create('native growth'); end;
function TInstructionStreamView.ResolveNative: Boolean; begin raise Exception.Create('native resolution'); end;
function TInstructionStreamView.EncodeNative(const Command: TCommand): Boolean; begin raise Exception.Create('native encode'); end;
function TInstructionStreamView.RelocateNative: Boolean; begin raise Exception.Create('native relocation'); end;
end.

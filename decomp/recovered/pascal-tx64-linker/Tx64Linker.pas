unit Tx64Linker;
interface
uses SysUtils, DsLocations;
{$A8}{$R-}{$Q-}
type
 TSymbolView = class
  Native04: array[0..11] of Byte;
  Flags: Cardinal;
  AddressValue: Integer;
  procedure Slot00; virtual; abstract;
  procedure Slot04; virtual; abstract;
  function ValueNative: Integer; virtual; abstract;
  procedure Slot0C; virtual; abstract;
  procedure Slot10; virtual; abstract;
  function AssignAddressNative(Value: Integer): Boolean; virtual; abstract;
 end;
 TFixup = packed record
  Offset: Integer;
  Kind, Width: Byte;
  Native06: Word;
  Symbol: TSymbolView;
  Target: Pointer;
 end;
 TFixups = array of TFixup;
 TCodeSymbol = packed record
  Offset: Integer;
  Width: Byte;
  Native05: array[0..2] of Byte;
  Symbol: TSymbolView;
 end;
 TCodeSymbols = array of TCodeSymbol;
 TInstructionStreamView = class
  Commands: Pointer; Count, Capacity: Integer;
  Buffer: PByte;
  BufferSize, Position: Integer;
  Fixups: TFixups; FixupCount: Integer;
  Symbols: TCodeSymbols; SymbolCount: Integer;
  State: array[0..35] of Byte;
  function RecordFixup(AKind, AWidth: Byte; ASymbol: TSymbolView; ATarget: Pointer): Boolean;
 end;
 TProgramCommandsView = class
  Commands: Pointer; Count, Capacity: Integer;
  ProgramObject: TProgramView;
  function FinalizeNative(Stream: TInstructionStreamView): Boolean;
  function PrepareSymbolsNative(Stream: TInstructionStreamView): Boolean;
  function PrepareCodeNative(Stream: TInstructionStreamView): Boolean;
  function AssignFrameOffsetsNative: Boolean;
  procedure ResetNative;
 end;
 TProgramListView = class
  function ItemNative(Index: Integer): TProgramCommandsView;
 end;
 TLinkerView = class
  Programs: TProgramListView; Native08, RootProgram: Pointer;
  function ProgramCountNative: Integer;
  function ProgramAt(Index: Integer): TProgramCommandsView;
  function FinalizePrograms(Stream: TInstructionStreamView): Boolean;
  function PrepareSymbols(Stream: TInstructionStreamView): Boolean;
  function PrepareCode(Stream: TInstructionStreamView): Boolean;
  function AssignFrameOffsets: Boolean;
  procedure ResetPrograms;
 end;
implementation
function TInstructionStreamView.RecordFixup(AKind, AWidth: Byte; ASymbol: TSymbolView; ATarget: Pointer): Boolean;
begin
 if High(Fixups)<=FixupCount then SetLength(Fixups,FixupCount+$400);
 with Fixups[FixupCount] do begin
  Offset := Position; Kind := AKind; Width := AWidth;
  Symbol := ASymbol; Target := ATarget;
 end;
 Inc(FixupCount); Result := True;
end;
function TLinkerView.ProgramAt(Index: Integer): TProgramCommandsView;
begin raise Exception.Create('native program item; source draft deferred'); end;
function TLinkerView.FinalizePrograms(Stream: TInstructionStreamView): Boolean;
var I: Integer;
begin
 Result := False;
 for I := ProgramCountNative-1 downto 0 do
  if not ProgramAt(I).FinalizeNative(Stream) then Exit;
 Result := True;
end;
function TLinkerView.PrepareSymbols(Stream: TInstructionStreamView): Boolean;
var I: Integer;
begin
 Result := False;
 for I := ProgramCountNative-1 downto 0 do
  if not ProgramAt(I).PrepareSymbolsNative(Stream) then Exit;
 Result := True;
end;
function TLinkerView.PrepareCode(Stream: TInstructionStreamView): Boolean;
var I: Integer;
begin
 Result := False;
 for I := ProgramCountNative-1 downto 0 do
  if not ProgramAt(I).PrepareCodeNative(Stream) then Exit;
 Result := True;
end;
function TLinkerView.AssignFrameOffsets: Boolean;
var I: Integer;
begin
 Result := False;
 for I := ProgramCountNative-1 downto 0 do
  if not ProgramAt(I).AssignFrameOffsetsNative then Exit;
 Result := True;
end;
procedure TLinkerView.ResetPrograms;
var I: Integer;
begin
 for I := ProgramCountNative-1 downto 0 do ProgramAt(I).ResetNative;
end;
{ Compile-only anchors. Bound to independently inspected native entries. }
function TLinkerView.ProgramCountNative: Integer; begin raise Exception.Create('native count'); end;
function TProgramListView.ItemNative(Index: Integer): TProgramCommandsView; begin raise Exception.Create('native item'); end;
function TProgramCommandsView.FinalizeNative(Stream: TInstructionStreamView): Boolean; begin raise Exception.Create('native finalize'); end;
function TProgramCommandsView.PrepareSymbolsNative(Stream: TInstructionStreamView): Boolean;
begin ProgramObject.Slot20; Result := True; end;
function TProgramCommandsView.PrepareCodeNative(Stream: TInstructionStreamView): Boolean; begin raise Exception.Create('native code'); end;
function TProgramCommandsView.AssignFrameOffsetsNative: Boolean; begin raise Exception.Create('native frame'); end;
procedure TProgramCommandsView.ResetNative;
begin ProgramObject.Slot50; end;
end.

unit Tx64Resolver;
interface
uses SysUtils;
{$A8}{$R-}{$Q-}
type
 TSymbolFlags = set of 0..31;
 TSymbolView = class
  Native04: array[0..11] of Byte;
  Flags: TSymbolFlags;
  AddressValue: Integer;
  procedure Slot00; virtual; abstract;
  procedure Slot04; virtual; abstract;
  function ValueNative: Integer; virtual; abstract;
 end;
 TProgramSymbolView = class(TSymbolView)
  Native18: array[0..$5F] of Byte;
  FrameSize, ArgumentsSize: Integer;
 end;
 TRegister = packed record Kind, Index: Byte; end;
 TImmediate = packed record
  Value: Integer; Tail: array[0..2] of Byte;
 end;
 PImmediate = ^TImmediate;
 TMemory = packed record
  Base, Index: TRegister; Scale: Byte; Displacement: Integer;
 end;
 TArgument = packed record
  Kind, Width: Byte;
  Reg: TRegister;
  Memory: TMemory;
  Immediate: TImmediate;
  Symbol: TSymbolView;
  Fixup: Byte;
 end;
 TCommand = packed record
  Left, Right: TArgument;
  Native32: Word;
  Instruction: Pointer;
  Kind: Byte;
 end;
 PCommands = ^TCommands;
 TCommands = array[0..$FFFFFF] of TCommand;
 TInstructionStreamView = class
  Commands: PCommands;
  Count, Capacity: Integer;
  function Resolve: Boolean;
 end;
 function IsStackSymbolNative(Symbol: TSymbolView): Boolean;
 function GetImmediateNative(const Value: TImmediate): Integer;
 procedure SetImmediateNative(var Value: TImmediate; Number: Integer);
implementation
function TInstructionStreamView.Resolve: Boolean;
var I: Integer; Command: ^TCommand; Arg: ^TArgument; J: Integer;
 Kind: Byte; Sym: TSymbolView; Value: Integer;
begin
 Result := False;
 for I := Count-1 downto 0 do begin
  Command := @Commands^[I];
  Arg := @Command.Left;
  for J := 0 to 1 do begin
   Kind := Arg.Fixup;
   if Kind in [5,6,7] then begin
    if not (2 in Arg.Symbol.Flags) then Exit;
    if Kind=6 then Value := Arg.Symbol.ValueNative*GetImmediateNative(Arg.Immediate)
    else if Kind=7 then Value := Arg.Symbol.ValueNative+GetImmediateNative(Arg.Immediate)
    else Value := Arg.Symbol.ValueNative;
    SetImmediateNative(Arg.Immediate,Value);
    Arg.Fixup := 0;
   end else if Kind in [8,9] then begin
    if not (Arg.Symbol is TProgramSymbolView) then Exit;
    if not (2 in Arg.Symbol.Flags) then Exit;
    if Kind=8 then Value := TProgramSymbolView(Arg.Symbol).FrameSize
    else Value := TProgramSymbolView(Arg.Symbol).ArgumentsSize;
    SetImmediateNative(Arg.Immediate,Value);
    Arg.Fixup := 0;
   end else if Kind=4 then begin
    if not IsStackSymbolNative(Arg.Symbol) then Exit;
    Sym := Arg.Symbol;
    if not (1 in Sym.Flags) then Exit;
    if Arg.Kind=2 then Value := GetImmediateNative(PImmediate(@Arg.Memory.Displacement)^)+Sym.AddressValue
    else Value := GetImmediateNative(Arg.Immediate)+Sym.AddressValue;
    if Arg.Kind=2 then SetImmediateNative(PImmediate(@Arg.Memory.Displacement)^,Value)
    else SetImmediateNative(Arg.Immediate,Value);
    Arg.Fixup := 0;
   end;
   Arg := @Command.Right;
  end;
 end;
 Result := True;
end;
{ Native boundary anchors; never installed. }
function GetImmediateNative(const Value: TImmediate): Integer; begin raise Exception.Create('native immediate read'); end;
procedure SetImmediateNative(var Value: TImmediate; Number: Integer); begin raise Exception.Create('native immediate write'); end;
function IsStackSymbolNative(Symbol: TSymbolView): Boolean; begin raise Exception.Create('native stack symbol predicate'); end;
end.

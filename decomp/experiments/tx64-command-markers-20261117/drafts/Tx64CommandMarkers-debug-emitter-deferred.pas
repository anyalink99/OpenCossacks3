unit Tx64CommandMarkers;
interface
uses SysUtils, DsCodegen, DsLocations;
{$A1}{$R-}{$Q-}{$W-}
type
 TEntryStateView = class(TScriptSymbolView)
  Native18: array[0..27] of Byte;
  EntryClaimed: Byte;
  function ClaimEntry: Boolean;
 end;
 TMnemonicLookupView = class
  function LookupNative(const Name: AnsiString; const Left, Right: TArgument): Pointer;
 end;
 TMarkerStreamView = class(TCommandStreamView)
  function AppendNative(const Command: TCommand): Boolean;
  function EmitProgram(Symbol: TScriptSymbolView): Boolean;
  function EmitDebug(const Prog: TProgramView; const Skip: Boolean; Line, Column: Integer): Boolean;
 end;
function IsKind7Native(Symbol: TScriptSymbolView): Boolean;
function IsKind3Native(Symbol: TScriptSymbolView): Boolean;
function MnemonicsNative: TMnemonicLookupView;
procedure DebugBridgeNative(Block, Frame: Pointer; Line, Column: Integer); stdcall;
implementation
function TEntryStateView.ClaimEntry: Boolean;
begin
 Result:=False;
 if EntryClaimed=0 then begin EntryClaimed:=1; Result:=True; end;
end;
{$W+}
function TMarkerStreamView.EmitProgram(Symbol: TScriptSymbolView): Boolean;
var Command:TCommand;
begin
 Result:=False;
 if not(IsKind7Native(Symbol)or IsKind3Native(Symbol))then Exit;
 if TEntryStateView(Symbol).ClaimEntry then begin
  ClearCommand(Command); Command.Kind:=2; Command.Left.Symbol:=Symbol;
  if AppendNative(Command)then Result:=True;
 end;
end;
{$W-}
function TMarkerStreamView.EmitDebug(const Prog: TProgramView; const Skip: Boolean; Line, Column: Integer): Boolean;
var Command:TCommand;
begin
 with Command do begin
  Result:=False;
  if Prog=nil then Exit;
  if not Skip then begin
   ClearCommand(Command);
   Left.ResetNative(3); Left.Width:=3; SetImmediate(Left.Immediate,Column);
   Instruction:=MnemonicsNative.LookupNative('push',Left,Right);
   if not AppendNative(Command)then Exit;
   Left.ResetNative(3); Left.Width:=3; SetImmediate(Left.Immediate,Line);
   Instruction:=MnemonicsNative.LookupNative('push',Left,Right);
   if not AppendNative(Command)then Exit;
   Left.ResetNative(1); Left.Width:=3; Left.Reg.Kind:=1; Left.Reg.Index:=5;
   Right.ResetNative(0);
   Instruction:=MnemonicsNative.LookupNative('push',Left,Right);
   if not AppendNative(Command)then Exit;
   Left.ResetNative(3); Left.Width:=3; SetImmediate(Left.Immediate,Integer(Prog.CurrentBlock));
   Right.ResetNative(0);
   Instruction:=MnemonicsNative.LookupNative('push',Left,Right);
   if not AppendNative(Command)then Exit;
   Left.ResetNative(3); Left.Width:=3; SetImmediate(Left.Immediate,Integer(@DebugBridgeNative)); Left.Fixup:=1;
   Instruction:=MnemonicsNative.LookupNative('call',Left,Right);
   if not AppendNative(Command)then Exit;
  end;
  Result:=True;
 end;
end;
function IsKind7Native(Symbol: TScriptSymbolView): Boolean; begin raise Exception.Create('accepted kind7 predicate'); end;
function IsKind3Native(Symbol: TScriptSymbolView): Boolean; begin raise Exception.Create('accepted kind3 predicate'); end;
function MnemonicsNative: TMnemonicLookupView; begin raise Exception.Create('native mnemonic library'); end;
function TMnemonicLookupView.LookupNative(const Name: AnsiString; const Left, Right: TArgument): Pointer; begin raise Exception.Create('native operand overload resolver'); end;
function TMarkerStreamView.AppendNative(const Command: TCommand): Boolean; begin raise Exception.Create('source command append boundary'); end;
procedure DebugBridgeNative(Block, Frame: Pointer; Line, Column: Integer); stdcall; begin raise Exception.Create('original runtime bridge'); end;
end.

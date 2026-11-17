unit Tx64ProgramPrepare;
interface
uses SysUtils, DsCodegen, DsLocations, Tx64Frames;
{$A8}{$R-}{$Q-}{$W-}
type
 TMnemonicLibraryView = class
  function LookupNative(const Name: AnsiString; const Left, Right: TArgument): Pointer;
 end;
 TProgramOutputView = class(TCommandStreamView)
  function EnterProgramNative(Prog: TProgramFrameView): Boolean;
  function AppendNative(const Command: TCommand): Boolean;
  function EmitDebugNative(const Prog: TProgramFrameView; const Skip: Boolean; Line, Column: Integer): Boolean;
 end;
 TProgramPreparationView = class(TLinkerProgramView)
  function EmitReturnNative(Prog: TProgramFrameView; CheckOnly: Boolean): Boolean;
  function PrepareProgram(Output: TProgramOutputView): Boolean;
 end;
function MnemonicsNative: TMnemonicLibraryView;
var DebugBefore, DebugAfter: Boolean;
implementation
function TProgramPreparationView.PrepareProgram(Output: TProgramOutputView): Boolean;
var Command: TCommand; I, CommandCount: Integer; Prog: TProgramFrameView;
begin
 with Command do begin
  Result:=False;
  if not(TObject(ProgramObject) is TProgramFrameView)then begin Result:=True; Exit; end;
  Prog:=TObject(ProgramObject) as TProgramFrameView;
  Output.EnterProgramNative(Prog);
  CommandCount:=Count;
  if not(((CommandCount<>0)and(Commands^[CommandCount-1].Kind=1))or EmitReturnNative(Prog,False))then Exit;
  if DebugBefore and not Output.EmitDebugNative(Prog,True,0,0)then Exit;
  ClearCommand(Command);
  Left.ResetNative(1); Left.Width:=3; Left.Reg.Kind:=1; Left.Reg.Index:=5;
  Instruction:=MnemonicsNative.LookupNative('push',Left,Right);
  if not Output.AppendNative(Command)then Exit;
  Right.ResetNative(1); Right.Width:=3; Right.Reg.Kind:=1; Right.Reg.Index:=4;
  Instruction:=MnemonicsNative.LookupNative('mov.u',Left,Right);
  if not Output.AppendNative(Command)then Exit;
  Left:=Right;
  Right.ResetNative(3); Right.Width:=3; Right.Symbol:=Prog; Right.Fixup:=8;
  Instruction:=MnemonicsNative.LookupNative('i.sub',Left,Right);
  if not Output.AppendNative(Command)then Exit;
  for I:=0 to Count-1 do begin
   if Commands^[I].Kind=1 then begin
    if DebugAfter and not Output.EmitDebugNative(Prog,True,0,0)then Exit;
    ClearCommand(Command);
    Left.ResetNative(1); Left.Width:=3; Left.Reg.Kind:=1; Left.Reg.Index:=4;
    Right.ResetNative(1); Right.Width:=3; Right.Reg.Kind:=1; Right.Reg.Index:=5;
    Instruction:=MnemonicsNative.LookupNative('mov.u',Left,Right);
    if not Output.AppendNative(Command)then Exit;
    Left:=Right; Right.ResetNative(0);
    Instruction:=MnemonicsNative.LookupNative('pop',Left,Right);
    if not Output.AppendNative(Command)then Exit;
    ClearCommand(Command);
    Left.ResetNative(3); Left.Width:=2; Left.Symbol:=Prog; Left.Fixup:=9;
    Instruction:=MnemonicsNative.LookupNative('ret',Left,Right);
    if not Output.AppendNative(Command)then Exit;
   end else if not Output.AppendNative(Commands^[I])then Exit;
  end;
  Result:=True;
 end;
end;
function TMnemonicLibraryView.LookupNative(const Name: AnsiString; const Left, Right: TArgument): Pointer; begin raise Exception.Create('native mnemonic lookup'); end;
function MnemonicsNative: TMnemonicLibraryView; begin raise Exception.Create('native mnemonic library'); end;
function TProgramOutputView.EnterProgramNative(Prog: TProgramFrameView): Boolean; begin raise Exception.Create('native program marker'); end;
function TProgramOutputView.AppendNative(const Command: TCommand): Boolean; begin raise Exception.Create('native command append'); end;
function TProgramOutputView.EmitDebugNative(const Prog: TProgramFrameView; const Skip: Boolean; Line, Column: Integer): Boolean; begin raise Exception.Create('native debug marker'); end;
function TProgramPreparationView.EmitReturnNative(Prog: TProgramFrameView; CheckOnly: Boolean): Boolean; begin raise Exception.Create('native return marker'); end;
end.

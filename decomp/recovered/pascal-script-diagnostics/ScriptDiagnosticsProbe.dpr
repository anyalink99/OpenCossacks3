library ScriptDiagnosticsProbe;
uses DsLocations, DsCodegen, DsDebugger, DsSourceFiles, DiagnosticsLayout;
var Token, Token2:TTokenView; Tokenizer:TTokenizerView; Prog:TProgramView;
 Watcher:TWatcherView; Manager:TManagerView; Compiler:TCompilerView;
 Stream:TCommandStreamView; Link:TInstructionStreamView;
 Text:AnsiString; P:Pointer; N:Integer; Flag:Boolean; B:Byte;
 Arg:TArgument; Imm:TImmediate; Command:TCommand;
 TokenClass:TClass;
 Options:TCompileOptions;
 SourceFiles:TScriptSourceView; Linker:TLinkerView;
 ScriptSymbol:TScriptSymbolView;
procedure Keep;
begin
 Flag:=Link.RecordSymbol(ScriptSymbol); Flag:=ScriptSymbol.AssignAddress(N);
 TokenClass:=TScriptSymbolView; P:=TypeInfo(TCodeSymbols);
 SourceFiles.AssignMergedSource(Text); Text:=IncludeFileName(Text); Flag:=Linker.Link;
 TokenClass:=TProgramView; TokenClass:=TTokenizerView; TokenClass:=TBlockView;
 TokenClass:=TWatcherView; TokenClass:=TManagerView; TokenClass:=TCompilerView;
 TokenClass:=TCommandStreamView; TokenClass:=TLinkerView; TokenClass:=TScriptSourceView;
 SetDebugger(GetDebugger);
 P:=TypeInfo(IDSDebugger);
 TokenClass:=TTokenView;
 Token.Clear; Token.AssignToken(Token2); Tokenizer.SetSource(Text); B:=Tokenizer.Advance;
 Flag:=Prog.AttachSource(P,Text); Prog.DetachCompileInfo; Prog:=Prog.RootProgram;
 Prog:=Watcher.ProgramObject; Manager.ReportError(Text,[N]); Options:=Manager.CompileOptions(Flag,Flag);
 Prog:=Manager.CompileText(Text,Options); Prog:=Compiler.CurrentObject; Flag:=Compiler.HasProgram;
 Flag:=Compiler.EmitLocation(Flag,N,N); 
  Flag:=Link.EmitByte(B); Flag:=Link.Finish(P,N);
 SetImmediate(Imm,N); ClearArgument(Arg,B); ClearCommand(Command);
end;
exports Keep, SizeCodeSymbol, OffsetSymbolFlags, OffsetSymbolAddress, OffsetProgramCodeSize, OffsetCodeSymbolWidth, OffsetCodeSymbolTarget,
 SizeRegister,
 SizeMemory,
 SizeImmediate,
 SizeArgument,
 SizeCommand,
 SizeOptions,
 OffsetTokenText,
 OffsetTokenKind,
 OffsetTokenColumn,
 OffsetTokenLine,
 OffsetTokenizerSource,
 OffsetTokenizerPosition,
 OffsetTokenizerLocation,
 OffsetTokenizerPrevious,
 OffsetProgramSource,
 OffsetProgramCompileInfo,
 OffsetProgramCodeBuffer,
 OffsetProgramCurrentBlock,
 OffsetProgramParent,
 OffsetBlockProgram,
 OffsetWatcherFrame,
 OffsetWatcherBlock,
 OffsetWatcherLine,
 OffsetWatcherColumn,
 OffsetManagerErrors,
 OffsetManagerFailed,
 OffsetCompilerOptions,
 OffsetCompilerCurrent,
 OffsetCompilerOutput,
 OffsetStreamCommands,
 OffsetStreamBuffer,
 OffsetStreamPosition,
 OffsetStreamState,
 OffsetLinkerRoot,
 OffsetMergedSource,
 OffsetSourceFiles;
begin end.

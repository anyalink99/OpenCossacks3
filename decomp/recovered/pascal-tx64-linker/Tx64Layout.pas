unit Tx64Layout;
interface
uses Tx64Linker;
function SizeFixup: Integer;
function SizeCodeSymbol: Integer;
function OffsetFixupKind: Integer;
function OffsetFixupWidth: Integer;
function OffsetFixupSymbol: Integer;
function OffsetFixupTarget: Integer;
function OffsetStreamFixups: Integer;
function OffsetStreamFixupCount: Integer;
function OffsetStreamSymbols: Integer;
function OffsetStreamSymbolCount: Integer;
function OffsetProgramObject: Integer;
function OffsetLinkerPrograms: Integer;
implementation
function SizeFixup: Integer; begin Result := SizeOf(TFixup); end;
function SizeCodeSymbol: Integer; begin Result := SizeOf(TCodeSymbol); end;
function OffsetFixupKind: Integer; var P:^TFixup; begin P:=nil; Result:=Integer(@P.Kind); end;
function OffsetFixupWidth: Integer; var P:^TFixup; begin P:=nil; Result:=Integer(@P.Width); end;
function OffsetFixupSymbol: Integer; var P:^TFixup; begin P:=nil; Result:=Integer(@P.Symbol); end;
function OffsetFixupTarget: Integer; var P:^TFixup; begin P:=nil; Result:=Integer(@P.Target); end;
function OffsetStreamFixups: Integer; var P:TInstructionStreamView; begin P:=nil; Result:=Integer(@P.Fixups); end;
function OffsetStreamFixupCount: Integer; var P:TInstructionStreamView; begin P:=nil; Result:=Integer(@P.FixupCount); end;
function OffsetStreamSymbols: Integer; var P:TInstructionStreamView; begin P:=nil; Result:=Integer(@P.Symbols); end;
function OffsetStreamSymbolCount: Integer; var P:TInstructionStreamView; begin P:=nil; Result:=Integer(@P.SymbolCount); end;
function OffsetProgramObject: Integer; var P:TProgramCommandsView; begin P:=nil; Result:=Integer(@P.ProgramObject); end;
function OffsetLinkerPrograms: Integer; var P:TLinkerView; begin P:=nil; Result:=Integer(@P.Programs); end;
end.

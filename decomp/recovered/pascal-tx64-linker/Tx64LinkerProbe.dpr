library Tx64LinkerProbe;
uses Tx64Linker, Tx64Layout;
var S:TInstructionStreamView; L:TLinkerView; F:Boolean; K:Byte; P:Pointer; Sym:TSymbolView; T:TClass;
procedure Keep;
begin
 F:=S.RecordFixup(K,K,Sym,P);
 F:=L.FinalizePrograms(S); F:=L.PrepareSymbols(S); F:=L.PrepareCode(S);
 F:=L.AssignFrameOffsets; L.ResetPrograms; P:=L.ProgramAt(0);
 P:=TypeInfo(TFixups); T:=TSymbolView; T:=TInstructionStreamView;
end;
exports Keep, SizeFixup, SizeCodeSymbol, OffsetFixupKind, OffsetFixupWidth,
 OffsetFixupSymbol, OffsetFixupTarget, OffsetStreamFixups, OffsetStreamFixupCount,
 OffsetStreamSymbols, OffsetStreamSymbolCount, OffsetProgramObject, OffsetLinkerPrograms;
begin end.

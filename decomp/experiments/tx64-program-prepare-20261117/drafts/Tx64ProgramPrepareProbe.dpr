library Tx64ProgramPrepareProbe;
uses Tx64ProgramPrepare;
var Link:TProgramPreparationView; Output:TProgramOutputView; Flag:Boolean; C:TClass;
procedure Keep;
begin Flag:=Link.PrepareProgram(Output); C:=TProgramPreparationView; C:=TProgramOutputView; end;
exports Keep;
begin end.

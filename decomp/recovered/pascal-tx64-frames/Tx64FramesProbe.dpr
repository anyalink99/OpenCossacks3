library Tx64FramesProbe;
uses Tx64Frames;
var Link:TLinkerProgramFrameView; Flag:Boolean; C:TClass;
procedure Keep;
begin Flag:=AssignFrameOffsets(Link); C:=TProgramFrameView; C:=TSymbolFrameView; C:=TBlockFrameView; C:=TLinkerProgramFrameView; end;
exports Keep;
begin end.

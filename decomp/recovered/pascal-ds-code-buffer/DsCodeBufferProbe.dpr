library DsCodeBufferProbe;
uses DsCodeBuffer, DsBufferLayout;
var ProgramView:TProgramBufferView; P:Pointer; Size:Integer; Protection:Cardinal; C:TClass;
procedure Keep;
begin
 Protection:=MakeExecutable(P,Size,Protection);
 ReleaseCode(P,Size); ResizeCode(P,Size,Size);
 ProgramView.InstallCode(P,Size); C:=TProgramBufferView;
end;
exports Keep, OffsetCodeBuffer, OffsetProtection, OffsetApplied, OffsetCodeSize;
begin end.

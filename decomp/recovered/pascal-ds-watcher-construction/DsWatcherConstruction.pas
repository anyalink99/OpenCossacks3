unit DsWatcherConstruction;
interface
{$A8}{$R-}{$Q-}
type
 { Native watcher: original class cell/VMT owns allocation and lifetime. }
 TWatcherFactory=class
  Frame:Pointer;
  Block:Pointer;
  Line,Column:Integer;
  constructor CreateWatcher(ABlock,AFrame:Pointer; ALine,AColumn:Integer); virtual;
 end;
implementation
constructor TWatcherFactory.CreateWatcher(ABlock,AFrame:Pointer; ALine,AColumn:Integer);
begin
 Block:=ABlock;
 Frame:=AFrame;
 Line:=ALine;
 Column:=AColumn;
end;
end.

unit DsStreamGrowth;
interface
uses DsCodeBuffer;
{$A8}{$R-}{$Q-}
type
 TStreamGrowthView = class
  Commands: Pointer;
  Count, Capacity: Integer;
  Buffer: Pointer;
  BufferSize, Position: Integer;
  procedure Grow(Size: Integer);
 end;
implementation
procedure TStreamGrowthView.Grow(Size: Integer);
begin
 if Size>Position then
  try
   ResizeCode(Buffer,Size,BufferSize);
   BufferSize:=Size;
  except
  end;
end;
end.

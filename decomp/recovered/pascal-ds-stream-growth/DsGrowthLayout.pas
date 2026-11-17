unit DsGrowthLayout;
interface
uses DsStreamGrowth;
function OffsetBuffer: Integer;
function OffsetBufferSize: Integer;
function OffsetPosition: Integer;
implementation
function OffsetBuffer: Integer; var P:TStreamGrowthView; begin P:=nil; Result:=Integer(@P.Buffer); end;
function OffsetBufferSize: Integer; var P:TStreamGrowthView; begin P:=nil; Result:=Integer(@P.BufferSize); end;
function OffsetPosition: Integer; var P:TStreamGrowthView; begin P:=nil; Result:=Integer(@P.Position); end;
end.

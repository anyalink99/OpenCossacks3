unit DsBufferLayout;
interface
uses DsCodeBuffer;
function OffsetCodeBuffer: Integer;
function OffsetProtection: Integer;
function OffsetApplied: Integer;
function OffsetCodeSize: Integer;
implementation
function OffsetCodeBuffer: Integer; var P:TProgramBufferView; begin P:=nil; Result:=Integer(@P.CodeBuffer); end;
function OffsetProtection: Integer; var P:TProgramBufferView; begin P:=nil; Result:=Integer(@P.MemoryProtection); end;
function OffsetApplied: Integer; var P:TProgramBufferView; begin P:=nil; Result:=Integer(@P.ProtectionApplied); end;
function OffsetCodeSize: Integer; var P:TProgramBufferView; begin P:=nil; Result:=Integer(@P.CodeSize); end;
end.

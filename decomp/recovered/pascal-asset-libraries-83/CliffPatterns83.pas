unit CliffPatterns83;
{$C-}{$R-}{$Q-}{$B-}
interface
uses CliffBlocks83;
type TCliffPattern=packed record
 Corners:array[0..3]of Byte;Flags:array[0..3]of Byte;
 Native08,Native09:Byte;BlockIndex:ShortInt;Mode:Byte;
end;
 PCliffSingle=^Single;
function CliffIndexInRange(Value,Minimum,Maximum:Integer):Boolean;
procedure ResetCliffPattern(var Pattern:TCliffPattern);
function TakeCliffTernaryDigit(var Value:Byte):Byte;
procedure DecodeCliffPattern(Code:Byte;var Pattern:TCliffPattern);
{ Native ABI: both const inputs must reference complete readable 16-byte vectors. }
procedure KeepCliffPatterns83;
implementation
uses SysUtils;
function CliffIndexInRange(Value,Minimum,Maximum:Integer):Boolean;
begin raise Exception.Create('Retained native boundary');end;
procedure ResetCliffPattern(var Pattern:TCliffPattern);
begin Pattern.Corners[0]:=0;Pattern.Corners[1]:=0;Pattern.Corners[2]:=0;Pattern.Corners[3]:=0;Pattern.Flags[0]:=0;Pattern.Flags[1]:=0;Pattern.Flags[2]:=0;Pattern.Flags[3]:=0;Pattern.Native09:=0;Pattern.Native08:=0;Pattern.BlockIndex:=-1;Pattern.Mode:=0;end;
function TakeCliffTernaryDigit(var Value:Byte):Byte;
begin Result:=Value mod 3;Value:=Value div 3;end;
procedure DecodeCliffPattern(Code:Byte;var Pattern:TCliffPattern);
begin if CliffIndexInRange(0,80,Code)then begin Pattern.Corners[3]:=TakeCliffTernaryDigit(Code);Pattern.Corners[2]:=TakeCliffTernaryDigit(Code);Pattern.Corners[1]:=TakeCliffTernaryDigit(Code);Pattern.Corners[0]:=TakeCliffTernaryDigit(Code);Pattern.Native09:=0;Pattern.Native08:=0;end else ResetCliffPattern(Pattern);end;
var Pattern:TCliffPattern;Value:Byte;A,B:TCliffVector;
procedure KeepCliffPatterns83;begin CliffIndexInRange(0,0,0);ResetCliffPattern(Pattern);TakeCliffTernaryDigit(Value);DecodeCliffPattern(0,Pattern);end;end.

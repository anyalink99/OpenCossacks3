unit C3StateWire;
interface
uses Classes,SysUtils;
var StateFixtureModels:Boolean;StateModelCalls:Integer;
procedure RequireFixture;
procedure WriteString(Stream:TStream;const Value:AnsiString);
function ReadString(Stream:TStream):AnsiString;
function ReadTag(Stream:TStream;const Value:AnsiString):Boolean;
function ReadInteger(Stream:TStream):Integer;
function FoldPath(const Value:AnsiString):AnsiString;
implementation
procedure RequireFixture;
begin if not StateFixtureModels then raise Exception.Create('Retained native state boundary: fixture model disabled');Inc(StateModelCalls);end;
procedure WriteString(Stream:TStream;const Value:AnsiString);
var N:Integer;
begin RequireFixture;N:=Length(Value);Stream.WriteBuffer(N,4);if N>0 then Stream.WriteBuffer(Value[1],N);end;
function ReadString(Stream:TStream):AnsiString;
var N:Integer;
begin RequireFixture;Stream.ReadBuffer(N,4);if(N<0)or(N>65536)then raise Exception.Create('Invalid owned model length');SetLength(Result,N);if N>0 then Stream.ReadBuffer(Result[1],N);end;
function ReadTag(Stream:TStream;const Value:AnsiString):Boolean;
begin RequireFixture;Result:=ReadString(Stream)=Value;end;
function ReadInteger(Stream:TStream):Integer;
begin RequireFixture;Stream.ReadBuffer(Result,4);end;
function FoldPath(const Value:AnsiString):AnsiString;
begin RequireFixture;Result:=LowerCase(Value);end;
end.

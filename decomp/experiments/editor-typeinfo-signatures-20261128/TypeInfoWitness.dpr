library TypeInfoWitness;

uses TypInfo;

type
  TProbeCallback = function(var Index: Integer; const Name: AnsiString): Integer of object;
  TProbeStrings = array of AnsiString;
  TProbeEnumeration = (First, Second, Third);
  TProbeSet = set of TProbeEnumeration;

function Probe(Kind: Integer): Pointer;
begin
  case Kind of
    0: Result := TypeInfo(TProbeCallback);
    1: Result := TypeInfo(TProbeStrings);
  else
    Result := TypeInfo(TProbeSet);
  end;
end;

exports Probe;

begin
end.

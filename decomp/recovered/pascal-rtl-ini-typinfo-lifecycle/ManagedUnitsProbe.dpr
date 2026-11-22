library ManagedUnitsProbe;

uses TypInfo, IniFiles in 'IniFiles.pas';

procedure ProbeWrite(Instance: TCustomIniFile; const Section, Name: string;
  Value: Boolean);
begin
  Instance.WriteBool(Section, Name, Value);
end;

function ProbeIdentifiers(Value: Boolean): string;
begin
  Result := BooleanIdents[Value] + DotSep;
end;

exports ProbeWrite, ProbeIdentifiers;

begin
end.

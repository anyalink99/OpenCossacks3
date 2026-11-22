library RegistryCloseProbe;

uses Registry in 'Registry.pas';

function ProbeCreate: TRegistry;
begin
  Result := TRegistry.Create;
end;

procedure ProbeClose(Instance: TRegistry);
begin
  Instance.CloseKey;
end;

exports ProbeCreate, ProbeClose;

begin
end.

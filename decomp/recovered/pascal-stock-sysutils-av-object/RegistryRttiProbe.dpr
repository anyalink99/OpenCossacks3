library RegistryRttiProbe;
uses Windows, SysUtils in 'SysUtils.pas', Registry in '..\pascal-library-registry-rtti-overloads-20261121\Registry.pas', TypInfo;

function ProbeDefault: TRegistry;
begin
  Result := TRegistry.Create;
end;

function ProbeAccess(Access: LongWord): TRegistry;
begin
  Result := TRegistry.Create(Access);
end;

procedure ProbeClose(Registry: TRegistry);
begin
  Registry.CloseKey;
end;

function ProbeInstance(Instance: TObject; const Name: string;
  Kinds: TTypeKinds): PPropInfo;
begin
  Result := GetPropInfo(Instance, Name, Kinds);
end;

function ProbeClass(AClass: TClass; const Name: string;
  Kinds: TTypeKinds): PPropInfo;
begin
  Result := GetPropInfo(AClass, Name, Kinds);
end;

exports ProbeDefault, ProbeAccess, ProbeClose, ProbeInstance, ProbeClass;
begin
end.

unit GB00407690;
interface
procedure _IntfAddRef(const Dest: IInterface);
implementation
procedure _IntfAddRef(const Dest: IInterface);
begin
  if Dest <> nil then Dest._AddRef;
end;
end.

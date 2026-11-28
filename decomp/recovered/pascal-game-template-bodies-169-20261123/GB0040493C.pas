unit GB0040493C;
interface
procedure _ClassDestroy(Instance: TObject);
implementation
procedure _ClassDestroy(Instance: TObject);
begin
  Instance.FreeInstance;
end;
end.

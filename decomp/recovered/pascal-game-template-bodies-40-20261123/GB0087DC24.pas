unit GB0087DC24;
interface
type
TV0087DC24 = class;
TW0087DC24_1 = class;
TP0087DC24 = class(TObject) destructor Destroy; override; end;
TV0087DC24 = class(TP0087DC24)
  Pad0: array[0..155] of Byte;
  FA0: TW0087DC24_1;
  procedure dep_0087DBA0;
  destructor Destroy; override;
end;
TW0087DC24_1 = class(TObject)

end;
implementation
procedure TV0087DC24.dep_0087DBA0;
begin end;
destructor TP0087DC24.Destroy;
begin end;
destructor TV0087DC24.Destroy;
begin
  dep_0087DBA0;
  FA0.Free;
  inherited Destroy;
end;
end.

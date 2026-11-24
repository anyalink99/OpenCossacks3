unit GB0052F518;
interface
type
TW0052F518_0 = class;
TV0052F518 = class;
TW0052F518_2 = class;
TW0052F518_0 = class(TObject)

end;
TP0052F518 = class(TObject) destructor Destroy; override; end;
TV0052F518 = class(TP0052F518)
  Pad0: array[0..19] of Byte;
  F18: TW0052F518_0;
  Pad1: array[0..7] of Byte;
  F24: TW0052F518_2;
  destructor Destroy; override;
end;
TW0052F518_2 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW0052F518_2.dep_0089E1B4;
begin end;
destructor TP0052F518.Destroy;
begin end;
destructor TV0052F518.Destroy;
begin
  F18.Free;
  F24.dep_0089E1B4;
  inherited Destroy;
end;
end.

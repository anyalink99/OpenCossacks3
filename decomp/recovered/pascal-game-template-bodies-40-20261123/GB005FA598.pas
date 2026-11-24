unit GB005FA598;
interface
type
TV005FA598 = class;
TW005FA598_1 = class;
TW005FA598_2 = class;
TP005FA598 = class(TObject) destructor Destroy; override; end;
TV005FA598 = class(TP005FA598)
  Pad0: array[0..767] of Byte;
  F304: TW005FA598_2;
  destructor Destroy; override;
end;
TW005FA598_1 = class(TObject)

end;
TW005FA598_2 = class(TObject)

end;
var dep_009043E4: TW005FA598_1;
implementation
destructor TP005FA598.Destroy;
begin end;
destructor TV005FA598.Destroy;
begin
  if Pointer(Self) = Pointer(dep_009043E4) then begin
dep_009043E4 := TW005FA598_1(0);
end;
  F304.Free;
  inherited Destroy;
end;
end.

unit GB005D99FC;
interface
type
TV005D99FC = class;
TW005D99FC_1 = class;
TP005D99FC = class(TObject) destructor Destroy; override; end;
TV005D99FC = class(TP005D99FC)
  Pad0: array[0..187] of Byte;
  FC0: TW005D99FC_1;
  destructor Destroy; override;
end;
TW005D99FC_1 = class(TObject)
  procedure dep_0089E1B4;
end;
implementation
procedure TW005D99FC_1.dep_0089E1B4;
begin end;
destructor TP005D99FC.Destroy;
begin end;
destructor TV005D99FC.Destroy;
begin
  FC0.dep_0089E1B4;
  inherited Destroy;
end;
end.

unit GB0070EB14;
interface
type TL = class(TObject) procedure dep_0089E1B4; end;
type
TX = class(TObject)
  F4: TL;
  destructor Destroy; override;
end;
implementation
procedure TL.dep_0089E1B4; begin end;
destructor TX.Destroy;
begin
  F4.dep_0089E1B4;
  inherited Destroy;
end;
end.

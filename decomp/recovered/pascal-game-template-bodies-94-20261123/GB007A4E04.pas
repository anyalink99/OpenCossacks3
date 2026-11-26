unit GB007A4E04;
interface
type
TX = class(TObject)
  F4: TObject;
  F8: Integer;
  FC: TObject;
  procedure dep_007A4E90;
  destructor Destroy; override;
end;
implementation
procedure TX.dep_007A4E90; begin end;
destructor TX.Destroy;
begin
  dep_007A4E90;
  F4.Free;
  FC.Free;
  inherited Destroy;
end;
end.

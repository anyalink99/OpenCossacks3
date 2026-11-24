unit GB0089DD4C;
interface
type
TV0089DD4C = class;
TP0089DD4C = class(TObject) destructor Destroy; override; end;
TV0089DD4C = class(TP0089DD4C)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_0089E0F0(P0: Integer);
  procedure dep_0089E0C8(P0: Integer);
  destructor Destroy; override;
end;
implementation
procedure TV0089DD4C.dep_0089E0F0(P0: Integer);
begin end;
procedure TV0089DD4C.dep_0089E0C8(P0: Integer);
begin end;
destructor TP0089DD4C.Destroy;
begin end;
destructor TV0089DD4C.Destroy;
begin
  if (Self <> nil) and (F8 <> 0) then begin
dep_0089E0F0(0);
dep_0089E0C8(0);
end;
  inherited Destroy;
end;
end.

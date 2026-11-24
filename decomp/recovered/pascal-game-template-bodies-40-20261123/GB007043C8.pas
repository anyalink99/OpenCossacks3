unit GB007043C8;
interface
type
TV007043C8 = class;
TP007043C8 = class(TObject) destructor Destroy; override; end;
TV007043C8 = class(TP007043C8)
  Pad0: array[0..631] of Byte;
  F27C: Integer;
  F280: Integer;
  procedure dep_00703CFC(P0: Integer);
  destructor Destroy; override;
end;
procedure dep_0089151C(var P0);
implementation
procedure TV007043C8.dep_00703CFC(P0: Integer);
begin end;
procedure dep_0089151C(var P0);
begin end;
destructor TP007043C8.Destroy;
begin end;
destructor TV007043C8.Destroy;
begin
  dep_0089151C(F27C);
  dep_0089151C(F280);
  dep_00703CFC(0);
  inherited Destroy;
end;
end.

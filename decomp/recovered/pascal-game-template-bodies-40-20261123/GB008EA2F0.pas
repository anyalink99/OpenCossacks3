unit GB008EA2F0;
interface
type
TV008EA2F0 = class;
TP008EA2F0 = class(TObject) destructor Destroy; override; end;
TV008EA2F0 = class(TP008EA2F0)
  Pad0: array[0..859] of Byte;
  F360: Integer;
  F364: Integer;
  F368: Integer;
  F36C: Integer;
  destructor Destroy; override;
end;
procedure dep_0089151C(var P0);
implementation
procedure dep_0089151C(var P0);
begin end;
destructor TP008EA2F0.Destroy;
begin end;
destructor TV008EA2F0.Destroy;
begin
  if F360 <> 0 then begin
dep_0089151C(F360);
end;
  if F364 <> 0 then begin
dep_0089151C(F364);
end;
  if F368 <> 0 then begin
dep_0089151C(F368);
end;
  if F36C <> 0 then begin
dep_0089151C(F36C);
end;
  inherited Destroy;
end;
end.

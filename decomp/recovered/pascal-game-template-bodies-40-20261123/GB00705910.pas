unit GB00705910;
interface
type
TV00705910 = class;
TP00705910 = class(TObject) destructor Destroy; override; end;
TV00705910 = class(TP00705910)
  Pad0: array[0..59] of Byte;
  F40: Integer;
  destructor Destroy; override;
end;
procedure dep_00412B18(var P0);
implementation
procedure dep_00412B18(var P0);
begin end;
destructor TP00705910.Destroy;
begin end;
destructor TV00705910.Destroy;
begin
  if F40 <> 0 then begin
dep_00412B18(F40);
end;
  inherited Destroy;
end;
end.

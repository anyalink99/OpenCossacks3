unit GB00576F28;
interface
type
TV00576F28 = class;
TP00576F28 = class(TObject) destructor Destroy; override; end;
TV00576F28 = class(TP00576F28)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  destructor Destroy; override;
end;
procedure dep_00412B18(var P0);
implementation
procedure TV00576F28.V0;
begin end;
procedure TV00576F28.V1;
begin end;
procedure TV00576F28.V2;
begin end;
procedure dep_00412B18(var P0);
begin end;
destructor TP00576F28.Destroy;
begin end;
destructor TV00576F28.Destroy;
begin
  V2;
  if F14 <> 0 then begin
dep_00412B18(F14);
end;
  inherited Destroy;
end;
end.

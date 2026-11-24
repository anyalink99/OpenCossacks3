unit GB00803330;
interface
type
TV00803330 = class;
TW00803330_1 = class;
TP00803330 = class(TObject) destructor Destroy; override; end;
TV00803330 = class(TP00803330)
  Pad0: array[0..43] of Byte;
  F30: TW00803330_1;
  procedure dep_00803210(P0: Integer);
  procedure dep_00803150(P0: Integer);
  procedure dep_008031DC;
  procedure dep_00890768;
  destructor Destroy; override;
end;
TW00803330_1 = class(TObject)

end;
implementation
procedure TV00803330.dep_00803210(P0: Integer);
begin end;
procedure TV00803330.dep_00803150(P0: Integer);
begin end;
procedure TV00803330.dep_008031DC;
begin end;
procedure TV00803330.dep_00890768;
begin end;
destructor TP00803330.Destroy;
begin end;
destructor TV00803330.Destroy;
begin
  dep_00803210(0);
  dep_00803150(0);
  dep_008031DC;
  dep_00890768;
  F30.Free;
  inherited Destroy;
end;
end.

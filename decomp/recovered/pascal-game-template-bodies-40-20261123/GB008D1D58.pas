unit GB008D1D58;
interface
type
TV008D1D58 = class;
TP008D1D58 = class(TObject) destructor Destroy; override; end;
TV008D1D58 = class(TP008D1D58)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  destructor Destroy; override;
end;
procedure dep_0040761C(var P0);
implementation
procedure dep_0040761C(var P0);
begin end;
destructor TP008D1D58.Destroy;
begin end;
destructor TV008D1D58.Destroy;
begin
  dep_0040761C(F4C);
  dep_0040761C(F50);
  dep_0040761C(F54);
  dep_0040761C(F58);
  dep_0040761C(F5C);
  inherited Destroy;
end;
end.

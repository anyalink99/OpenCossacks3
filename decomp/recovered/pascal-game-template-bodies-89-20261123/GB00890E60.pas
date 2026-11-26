unit GB00890E60;
interface
type
TV4 = record X, Y, Z, W: Single; end;
TC008905B0 = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure V10; virtual; abstract;
end;
TX = class(TObject)
  F4: TObject;
  F8: Integer;
  FC: TV4;
  procedure sub_00890E60(const V: TV4);
end;
implementation
procedure TX.sub_00890E60(const V: TV4);
begin
  FC := V;
  (F4 as TC008905B0).V10;
end;
end.

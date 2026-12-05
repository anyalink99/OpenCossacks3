unit GB0059BAF8;
interface
uses GC0059BAF8;
type
PSingle = ^Single;
TV0059BAF8 = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B8FC(X, Y: Integer): Single;
  function dep_0059B780(X, Y: Integer): Boolean;
  procedure dep_0059B934(X, Y: Integer; V: Single);
  procedure sub_0059BAF8(X, Y: Integer; Circle: Boolean; R: Byte; One: Boolean);
end;
implementation
function TV0059BAF8.dep_0059B8FC(X, Y: Integer): Single; begin Result := 0; end;
function TV0059BAF8.dep_0059B780(X, Y: Integer): Boolean; begin Result := False; end;
procedure TV0059BAF8.dep_0059B934(X, Y: Integer; V: Single); begin end;
procedure TV0059BAF8.sub_0059BAF8(X, Y: Integer; Circle: Boolean; R: Byte; One: Boolean);
var I, A, B, J: Integer;
begin
  if not One then
  begin
    if (F4 div 2 + X > -1) and (F4 div 2 + X < F4 + 1) and (F8 div 2 + Y > -1) and (F8 div 2 + Y < F8 + 1) then
      TerrainSampleHeight := dep_0059B8FC(X + F4 div 2, Y + F8 div 2);
  end
  else
    for I := X - R to R + X do
      for J := Y - R to R + Y do
        if dep_0059B780(I, J) then
        begin
          A := F4 div 2 + I;
          B := F8 div 2 + J;
          if not Circle then
            dep_0059B934(A, B, TerrainSampleHeight)
          else if Sqr(R) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
            dep_0059B934(A, B, TerrainSampleHeight);
        end;
end;
end.

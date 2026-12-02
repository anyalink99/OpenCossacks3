library GameTemplateBodiesXStretchBrush;
uses
  XStretchBrush;
var Keep: array[0..0] of Pointer;
begin
  Keep[0] := @XStretchBrush.TXStretchGroupInfo.Destroy;
end.

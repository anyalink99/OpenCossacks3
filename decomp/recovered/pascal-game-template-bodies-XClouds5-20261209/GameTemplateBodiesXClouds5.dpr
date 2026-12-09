library GameTemplateBodiesXClouds5;
uses
  XClouds;
var Keep: array[0..1] of Pointer;
begin
  Keep[0] := @XClouds.TXCloudsBlock.Destroy;
  Keep[1] := Pointer(XClouds.TXCloudsBlock);  { links the class: its VMT and InitTable }
end.

library GameTemplateBodies168;
uses
  GB00880310,
  GB00404DC7,
  GB008F0AD4,
  GB0050675B,
  GB004C37DC,
  GB008C1F60;
var Keep: array[0..7] of Pointer;
begin
  Keep[0] := @GB00880310.TX.sub_00880310;
  Keep[1] := @GB00404DC7.sub_00404DC7;
  Keep[2] := @GB008F0AD4.TX.sub_008F0AD4;
  Keep[3] := @GB0050675B.TX.sub_0050675B;
  Keep[4] := @GB004C37DC.TX.Create;
  Keep[5] := @GB008C1F60.TX.sub_008C1F60;
  Keep[6] := Pointer(GB004C37DC.TC0089C04C);
  Keep[7] := Pointer(GB004C37DC.TC00892324);
end.

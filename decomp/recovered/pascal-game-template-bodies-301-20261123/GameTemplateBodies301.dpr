library GameTemplateBodies301;
uses
  GB00404574_X2,
  GB004260D8_X2,
  GB00425020_I4,
  GB00425784_IDX1;
var Keep: array[0..6] of Pointer;
begin
  Keep[0] := @GB00404574_X2.TObject.Free;
  Keep[1] := @GB004260D8_X2.TCollection.Add;
  Keep[2] := @GB00425020_I4.TList.Add;
  Keep[3] := @GB00425784_IDX1.TPersistent.Assign;
  Keep[4] := Pointer(GB004260D8_X2.TCollection);
  Keep[5] := Pointer(GB00425020_I4.TList);
  Keep[6] := Pointer(GB00425784_IDX1.TPersistent);
end.

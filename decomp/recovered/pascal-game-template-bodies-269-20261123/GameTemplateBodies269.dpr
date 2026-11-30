library GameTemplateBodies269;
uses
  GB00425024_G1,
  GB004ED38C_VCL1,
  GB0061051C_G5,
  GB006C45C0_G6,
  GB007171E4_P6,
  GB007172B0_P6,
  GB008D34FC_G3,
  GB008D7278_V2b;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB00425024_G1.TC00422354.Assign;
  Keep[1] := @GB004ED38C_VCL1.TOSWTexture.dep_004ED258;
  Keep[2] := @GB0061051C_G5.SetBitmapFormat;
  Keep[3] := @GB006C45C0_G6.SafeCopy;
  Keep[4] := @GB007171E4_P6.TXProject.sub_007171E4;
  Keep[5] := @GB007172B0_P6.TXProject.sub_007172B0;
  Keep[6] := @GB008D34FC_G3.TFormHelloScreen.Create;
  Keep[7] := @GB008D7278_V2b.TWideStrings.Error;
  Keep[8] := Pointer(GB00425024_G1.TC00422354);
  Keep[9] := Pointer(GB004ED38C_VCL1.TOSWTexture);
  Keep[10] := Pointer(GB008D7278_V2b.TWideStrings);
end.

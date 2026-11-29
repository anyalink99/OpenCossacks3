library GameTemplateBodies231;
uses
  GB0070BFE8_P11,
  GB006FB198_P12,
  GB005685D0_P12,
  GB0086EADC_P12,
  GB0046C604_P7,
  GB008E50FC_P9,
  GB004C94A8_P9,
  GB007DAEF0_Q2,
  GB007DC5AC_Q2,
  GB007DAD44_Q2;
var Keep: array[0..10] of Pointer;
begin
  Keep[0] := @GB0070BFE8_P11.TXDMScript.LoadSerialTypeClassFromStruct;
  Keep[1] := @GB006FB198_P12.sub_006FB198;
  Keep[2] := @GB005685D0_P12.TXLODActorLibrary.sub_005685D0;
  Keep[3] := @GB0086EADC_P12.TXAnimationCyclesList.Clear;
  Keep[4] := @GB0046C604_P7.TListBoxStrings.Move;
  Keep[5] := @GB008E50FC_P9.sub_008E50FC;
  Keep[6] := @GB004C94A8_P9.sub_004C94A8;
  Keep[7] := @GB007DAEF0_Q2.TXTopology.Destroy;
  Keep[8] := @GB007DC5AC_Q2.TXTopology.AddZone;
  Keep[9] := @GB007DAD44_Q2.TXTopology.Create;
  Keep[10] := Pointer(GB007DAD44_Q2.TC007D70BC);
end.

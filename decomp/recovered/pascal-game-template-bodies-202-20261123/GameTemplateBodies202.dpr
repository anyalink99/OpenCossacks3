library GameTemplateBodies202;
uses
  GB00403C80,
  GB00404954,
  GB004054F0,
  GB00405D84,
  GB00405EA0,
  GB00407634,
  GB00403460,
  GB004058CC,
  GB00406718,
  GB004033E0,
  GB00406B74,
  GB00405688,
  GB00405670,
  GB0040510C,
  GB0040470C,
  GB00405400,
  GB00404944,
  GB00405498,
  GB00405454,
  GB004049E4,
  GB00405424,
  GB00403F68,
  GB004039EC,
  GB0040761C,
  GB0040474C,
  GB004126A0,
  GB004126AC,
  GB004126C0,
  GB0040BDDC,
  GB0040BDBC,
  GB0040BD8C,
  GB0040D88C,
  GB0040D828,
  GB0040D6F4,
  GB0040D690,
  GB0040BC00,
  GB00420D5C,
  GB00420F98;
var Keep: array[0..37] of Pointer;
begin
  Keep[0] := @GB00403C80._ValLong;
  Keep[1] := @GB00404954._BeforeDestruction;
  Keep[2] := @GB004054F0._LStrFromPCharLen;
  Keep[3] := @GB00405D84._WStrLen;
  Keep[4] := @GB00405EA0._WStrCmp;
  Keep[5] := @GB00407634._IntfCopy;
  Keep[6] := @GB00403460._ROUND;
  Keep[7] := @GB004058CC.InternalUniqueString;
  Keep[8] := @GB00406718.__llmul;
  Keep[9] := @GB004033E0.UpCase;
  Keep[10] := @GB00406B74._DynArrayLength;
  Keep[11] := @GB00405688._LStrFromWStr;
  Keep[12] := @GB00405670._LStrFromArray;
  Keep[13] := @GB0040510C._InitImports;
  Keep[14] := @GB0040470C._IsClass;
  Keep[15] := @GB00405400._LStrClr;
  Keep[16] := @GB00404944._AfterConstruction;
  Keep[17] := @GB00405498._LStrLAsg;
  Keep[18] := @GB00405454._LStrAsg;
  Keep[19] := @GB004049E4.CheckJmp;
  Keep[20] := @GB00405424._LStrArrayClr;
  Keep[21] := @GB00403F68._SetEq;
  Keep[22] := @GB004039EC._FillChar;
  Keep[23] := @GB0040761C._IntfClear;
  Keep[24] := @GB0040474C.GetDynaMethod;
  Keep[25] := @GB004126A0.InterlockedIncrement;
  Keep[26] := @GB004126AC.InterlockedDecrement;
  Keep[27] := @GB004126C0.InterlockedExchangeAdd;
  Keep[28] := @GB0040BDDC.CompareText;
  Keep[29] := @GB0040BDBC.CompareMem;
  Keep[30] := @GB0040BD8C.CompareStr;
  Keep[31] := @GB0040D88C.StrPos;
  Keep[32] := @GB0040D828.StrLIComp;
  Keep[33] := @GB0040D6F4.StrLCopy;
  Keep[34] := @GB0040D690.StrLen;
  Keep[35] := @GB0040BC00.DivMod;
  Keep[36] := @GB00420D5C.GetTypeData;
  Keep[37] := @GB00420F98.GetPropInfos;
end.

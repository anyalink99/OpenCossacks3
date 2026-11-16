library LanClientRecordsProbe;
uses LanClientRecords;
var Keep: array[0..6] of Pointer;
begin
  Keep[0]:=@LanClientRecords.LanGetClientHostByIndex;
  Keep[1]:=@LanClientRecords.LanGetClientIDByIndex;
  Keep[2]:=@LanClientRecords.LanGetClientNameByIndex;
  Keep[3]:=@LanClientRecords.LanGetClientPlayerNameByIndex;
  Keep[4]:=@LanClientRecords.LanGetClientSpecByIndex;
  Keep[5]:=@LanClientRecords.LanSetClientPlayerNameByIndex;
  Keep[6]:=Pointer(TClientRecordManagerView);
end.

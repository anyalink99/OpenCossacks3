library RecordProbe;
uses RecordSync;
var Keep: array[0..8] of Pointer;
begin
  Keep[0]:=@RecordSync.RecordSynchStackFloatByName;
  Keep[1]:=@RecordSync.RecordSynchStackFloatByNameTestChanges;
  Keep[2]:=@RecordSync.RecordSynchStackIntByName;
  Keep[3]:=@RecordSync.RecordSynchStackIntByNameTestChanges;
  Keep[4]:=@RecordSync.RecordSynchStackStringByName;
  Keep[5]:=@RecordSync.RecordSynchStackStringByNameTestChanges;
  Keep[6]:=@RecordSync.RecordSynchState;
  Keep[7]:=@RecordSync.RecordSynchBeginByHandle;
  Keep[8]:=Pointer(TRecordManagerView);
end.

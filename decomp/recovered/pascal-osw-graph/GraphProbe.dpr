library GraphProbe;
uses Classes,C3OSWGraph;
procedure Retain(N:TOSWParserStruct;P:TOSWParserEx;S:TStream;var A,B:AnsiString);
begin
 P:=TOSWParserEx.Create;N:=P.AttachRoot(nil,A,'','');N.FindOrCreate(B);N.CopyFrom(N,True);N.WriteBinary(S);N.ReadBinary(S);N.Capacity;N.FindValue(A);N.HasReference;A:=N.ReferenceFile;B:=N.ReferenceKey;N.SetReferenceFile(A);N.SetReferenceKey(B);P.WriteBinary(S);P.ReadBinary(S);P.Find(A);OSWChild(A,N,A,B);ParseReference(A,A,B);SplitAssignment(A,A,B);IsIndexedName(A);GetReferenceParser(A);ResolveReferences(N);BeginReferences;EndReferences;ClearReferences;N.Free;P.Free;
end;
exports Retain;
begin end.

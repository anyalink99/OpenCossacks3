library CodecsProbe;
uses C3PacketCodecs, C3SaveReaders;
procedure RetainState(S:TScriptState;P:TProjectAccess;G:TGUIState);
begin S.LibraryObject;S.ClearSerials;P.Map;G.Load(nil);end;
procedure RetainReaders(A:TMapAccess;W:TWaterFields;T:TTrackList;L:TTrackLists;D:TDecals;C:TCountValue;X:TIndexValue;B:TBinaryItems;N:TNamedItems;I:TItemCollection;K:TCameraState;R:TReplayState);
begin
 A.Services;A.ServiceB0;A.ServiceB4;A.ServiceBC;A.ServiceD4;A.ServiceCC;
 W.Clear;W.Load(nil);W.Save(nil);W.Count;W.Item(0);
 T.Load(nil);T.Save(nil);T.ItemNode(0);L.SafeItem(0);L.Load(nil);L.Save(nil);L.Current;
 D.Clear;D.Load(nil);D.Save(nil);D.Count;D.Item(0);
 C.Load(nil);C.Save(nil);X.Load(nil);X.Save(nil);
 B.Load(nil);B.Save(nil);B.Count;B.Item(0);B.Clear;
 N.Load(nil);N.Save(nil);N.Count;N.Clear;
 I.Load(nil);I.Save(nil);I.Count;I.Item(0);I.Clear;K.Load(nil,0);K.Save(nil,0);
 R.Finish;R.AddPending(nil);R.PackageAt(0);R.TotalPayloadBytes;ReadStreamInteger(nil);
 R.Reset;R.Clear;R.Load(nil);R.Append(nil);AcquirePacket;ReleasePacket(nil);
end;
procedure Retain(P: TPacketWire);
var V: TPacketVector; S: AnsiString; I: Integer; B: Boolean; C: AnsiChar; U: Byte;
begin
  P.Kind; P.RouteA; P.RouteB; P.SetRouteB(0); P.Payload;
  P.BeginReadBits; P.EndReadBits; P.ReadTo(@I,4); P.ReadBitTo(B);
  P.ReadPackedFloatTo(V[0],0,1); P.ReadVectorTo(V); P.ReadPackedVectorTo(V,0,1);
  P.ReadIntegerTo(I); P.ReadInt24To(I); P.ReadStringTo(S); P.ReadShortStringTo(S);
  P.ReadByteTo(U); P.ReadBooleanTo(B); P.ReadCharTo(C); P.SetReadPosition(0);
  P.ReadBoolean; P.ReadByte; P.ReadChar; P.ReadBit; P.ReadPackedFloat(0,1);
  P.ReadVector; P.ReadPackedVector(0,1); P.ReadFloat; P.ReadInteger; P.ReadSmallInt;
  P.ReadString; P.ReadShortString; P.ReadWord; P.SaveToStream(nil); P.LoadFromStream(nil);
  P.ResetPacket(0); P.WriteAt(I,4,14); P.WriteVector(V); P.WritePackedVector(V,0,1);
  P.WriteSmallInt(0); P.WriteString(''); P.WriteShortString(''); P.WriteChar(' '); P.WriteWord(0);
  P.ResetRead; P.AssignPacket(P); P.WritePacket(P);
end;
exports Retain, RetainReaders, RetainState;
begin end.

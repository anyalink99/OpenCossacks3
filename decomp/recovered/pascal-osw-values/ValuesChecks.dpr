program ValuesChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3OSWProperties,C3OSWValues;
const NumericMarker:AnsiChar='*';
type
 TNode=C3OSWValues.TNode;
 TOwnedStore=class
 Gap004,Gap008:Integer;Count:Integer;Items:TList;
 constructor Create;destructor Destroy;override;
 end;
 TOwnedNode=class(TNode)
 Store:TOwnedStore;Payload:Byte;
 constructor CreateOwned(Owner:TOwnedNode;Doc:TDocument;const Name:AnsiString);
 destructor Destroy;override;
 end;
 TChangingStream=class(TMemoryStream)
 Calls:Integer;Expand,Fail:Boolean;
 function Write(const Buffer;Count:Longint):Longint;override;
 end;
var Checks,Lookups,ChildSaves:Integer;Doc:TDocument;Roots:TOwnedStore;Root:TOwnedNode;
procedure Check(Value:Boolean;const Name:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create('Check '+IntToStr(Checks)+': '+Name);end;
constructor TOwnedStore.Create;begin inherited Create;Items:=TList.Create;end;
destructor TOwnedStore.Destroy;var Item:TObject;begin while Items.Count>0 do begin Item:=TObject(Items[Items.Count-1]);Items.Delete(Items.Count-1);Item.Free;end;Items.Free;inherited Destroy;end;
constructor TOwnedNode.CreateOwned(Owner:TOwnedNode;Doc:TDocument;const Name:AnsiString);
begin inherited Create;Parent:=Owner;Document:=Doc;Key:=Name;Store:=TOwnedStore.Create;Children:=PCollectionViewNative(Store);
 if Owner<>nil then begin Owner.Store.Items.Add(Self);Owner.Store.Count:=Owner.Store.Items.Count;end;end;
destructor TOwnedNode.Destroy;
begin if Parent<>nil then begin TOwnedNode(Parent).Store.Items.Remove(Self);TOwnedNode(Parent).Store.Count:=TOwnedNode(Parent).Store.Items.Count;end;Store.Free;inherited Destroy;end;
function Lookup(Node:C3OSWProperties.TNode;const Name:AnsiString):C3OSWProperties.TNode;
var I:Integer;
begin if Name='v4' then Inc(Lookups);Result:=nil;for I:=0 to TOwnedNode(Node).Store.Items.Count-1 do if TNode(TOwnedNode(Node).Store.Items[I]).Key=Name then begin Result:=C3OSWProperties.TNode(TOwnedNode(Node).Store.Items[I]);Exit;end;end;
function Ensure(Node:C3OSWProperties.TNode;const Name:AnsiString):C3OSWProperties.TNode;
begin Result:=Lookup(Node,Name);if Result=nil then Result:=C3OSWProperties.TNode(TOwnedNode.CreateOwned(TOwnedNode(Node),Doc,Name));end;
function DocumentItem(Document:TDocument;Index:Integer):TNode;
begin Check(Document=Doc,'document receiver');Result:=TNode(Roots.Items[Index]);end;
procedure ChildSave(Node:TNode;Stream:TStream);
var B:Byte;
begin Inc(ChildSaves);B:=TOwnedNode(Node).Payload;Stream.WriteBuffer(B,1);end;
function TChangingStream.Write(const Buffer;Count:Longint):Longint;
begin Inc(Calls);if Fail and(Calls=3)then raise Exception.Create('Owned child write failure');Result:=inherited Write(Buffer,Count);if Expand and(Calls=2)then Roots.Count:=3;end;
procedure NumericNames;
var I:Integer;S:AnsiString;Digit,Marker:Boolean;
begin Check(not NumericSection(''),'empty numeric name');
 for I:=0 to 255 do begin S:=AnsiChar(I);Digit:=(I>=Ord('0'))and(I<=Ord('9'));Marker:=I=Ord(NumericMarker);
 Check(NumericSection(S)=(Digit or Marker),'all single byte names');Check(NumericSection(S+'bad')=Marker,'only first marker bypasses suffix checks');end;
 for I:=0 to 1000 do Check(NumericSection(IntToStr(I)),'decimal names');
 Check(not NumericSection('-1'),'negative not numeric');Check(not NumericSection('+1'),'plus not numeric');Check(not NumericSection(' 1'),'space not numeric');Check(not NumericSection('1.0'),'dot not numeric');
end;
procedure WideValues;
var I:Integer;W:WideString;
begin
 for I:=0 to 65535 do begin Root.Text:=IntToHex(I,4);W:=WideChar(I);Check(Root.DecodeWide=W,'all UTF16 code units');end;
 Root.Text:='00aA00fF';W:=WideChar($AA)+WideString(WideChar($FF));Check(Root.DecodeWide=W,'mixed hex case');
 W:=WideChar($D800)+WideString(WideChar(0))+WideChar($DC00)+WideChar($FFFF);C3OSWProperties.TNode(Root).SetWideValue(W);Check(Root.DecodeWide=W,'owned source write/decode roundtrip');
 Root.Text:='0041abc';Check(Root.DecodeWide='A','incomplete group truncated');Root.Text:='xyz';Check(Root.DecodeWide='','subquad invalid bytes truncate');
 Root.Text:='0041Q000';Check(Root.DecodeWide='0041Q000','invalid later quad resets whole result');Root.Text:='Q000';Check(Root.DecodeWide='Q000','invalid first quad fallback');Root.Text:='';Check(Root.DecodeWide='','empty wide');
end;
procedure Vectors;
var A,D,O:TVector4;B:TSerialVector3;C:TComponentCount;N:TNode;I,J,F:Integer;Active:Integer;
begin
 Check(SizeOf(TComponentCount)=4,'count carrier width');Check(SizeOf(TDocumentHandle)=4,'document carrier width');Check(SizeOf(TStreamHandle)=4,'stream carrier width');
 Check(Integer(@Root.Document)-Integer(Root)=8,'document offset');Check(Integer(@Root.Text)-Integer(Root)=16,'text offset');Check(Integer(@Doc.Writing)-Integer(Doc)=9,'mode offset');Check(Integer(@Roots.Count)-Integer(Roots)=12,'collection count offset');
 for J:=0 to 3 do begin A.V[J]:=J+1.25;D.V[J]:=100+J;end;
 N:=TNode(Ensure(C3OSWProperties.TNode(Root),'v4'));
 for J:=0 to 2 do C3OSWProperties.TNode(N).WriteSingle(AnsiString(AnsiChar(Ord('X')+J)),A.V[J]);
 C3OSWProperties.TNode(N).WriteSingle('W',A.W);
 for I:=0 to 511 do begin C.Value:=I;Active:=I and 255;if Active>4 then Active:=4;F:=Lookups;O:=Root.ReadVector4('v4',@D,C);Check(Lookups=F+2,'two lookup phases');
 for J:=0 to 3 do if J<Active then Check(O.V[J]=A.V[J],'requested vector slot')else Check(O.V[J]=D.V[J],'unrequested vector default');
 O:=Root.ReadVector4('missing',@D,C);for J:=0 to 3 do Check(O.V[J]=D.V[J],'whole missing default');end;
 for I:=0 to 255 do begin C.Value:=I;Doc.Writing:=True;for J:=0 to 2 do B[J]:=J+I/4;Check(Root.SerializeVector3(@B,'serial',C),'serialize write found');
 Doc.Writing:=False;for J:=0 to 2 do B[J]:=-1;Check(Root.SerializeVector3(@B,'serial',C),'serialize read found');
 for J:=0 to 2 do if J<I then Check(B[J]=J+I/4,'serialized slot')else Check(B[J]=-1,'unrequested serialized slot');end;
 C.Value:=0;Check(Root.SerializeVector3(nil,'serial',C),'zero count needs no vector dereference');Check(not Root.SerializeVector3(nil,'absent',C),'missing read false');
 C.Value:=4;C3OSWProperties.TNode(Root).WriteSingle('X',9);O:=Root.ReadVector4(#0,@D,C);Check(O.X=9,'nul self sentinel');
end;
procedure BinaryDocument;
var D:TDocumentHandle;H:TStreamHandle;M:TChangingStream;N:TOwnedNode;I,HeaderCount:Integer;Raw:AnsiString;Caught:Boolean;
begin
 for I:=0 to 2 do begin N:=TOwnedNode.CreateOwned(nil,Doc,'root'+IntToStr(I));N.Payload:=I+10;Roots.Items.Add(N);end;Roots.Count:=3;D.Value:=Doc;
 M:=TChangingStream.Create;H.Value:=M;try SaveBinary(D,H);Check(M.Size=11,'header plus modeled child bytes');SetLength(Raw,M.Size);M.Position:=0;M.ReadBuffer(Raw[1],Length(Raw));Check(Copy(Raw,1,4)=#20#21#22#23,'magic bytes');Move(Raw[5],HeaderCount,4);Check(HeaderCount=3,'four byte root count');Check(Copy(Raw,9,3)=#10#11#12,'native child callback order');Check(ChildSaves=3,'one callback per root');finally M.Free;end;
 M:=TChangingStream.Create;H.Value:=M;try Roots.Count:=0;SaveBinary(D,H);Check(M.Size=8,'empty binary header only');finally M.Free;end;
 M:=TChangingStream.Create;H.Value:=M;try Roots.Count:=2;M.Expand:=True;SaveBinary(D,H);SetLength(Raw,M.Size);M.Position:=0;M.ReadBuffer(Raw[1],Length(Raw));Move(Raw[5],HeaderCount,4);Check((HeaderCount=2)and(M.Size=11),'count reread after stream callback');finally M.Free;end;
 M:=TChangingStream.Create;H.Value:=M;try Roots.Count:=3;M.Fail:=True;Caught:=False;try SaveBinary(D,H);except Caught:=True;end;Check(Caught,'child failure propagates');Check(M.Size=8,'caller still owns usable stream after failure');finally M.Free;end;
end;
begin try
 FixtureMode:=True;FixtureFind:=Lookup;FixtureEnsure:=Ensure;FixtureDocumentItem:=DocumentItem;FixtureChildSave:=ChildSave;
 Doc:=TDocument.Create;Roots:=TOwnedStore.Create;Doc.Roots:=PCollectionViewNative(Roots);Root:=TOwnedNode.CreateOwned(nil,Doc,'owned');
 try NumericNames;WideValues;Vectors;BinaryDocument;finally Root.Free;
 while Roots.Items.Count>0 do begin TObject(Roots.Items[Roots.Items.Count-1]).Free;Roots.Items.Delete(Roots.Items.Count-1);end;Roots.Free;Doc.Free;end;
 Writeln('checks ',Checks,' models ',FixtureCalls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

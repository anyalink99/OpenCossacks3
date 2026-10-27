library ImportProbe;
uses Classes,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleImport;
procedure Retain(C:TCastleCollectionMethods;S:TStream;N:TOSWParserStruct;P:TOSWParserEx);
var B:Boolean;I:Integer;W:Word;F:Single;V:Byte;Text:AnsiString;
begin C.ReadBlockVariations(S);
 N.Clear;N.Attach(N);N.Detach(N);N.Find('');
 N.GetBoolean(B,'');N.GetInteger(I,'');N.GetWord(W,'');N.GetSingle(F,'');N.GetValue(Text,'');N.GetByte(V,'');
 P.LoadFile('');P.Item(0);N:=TOSWParserStruct.Create(nil);FreeDetachedNode(N);end;
exports Retain,FreeDetachedNode;
begin end.

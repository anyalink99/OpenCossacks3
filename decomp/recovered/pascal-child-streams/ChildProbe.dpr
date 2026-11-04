// Compile-only MAP/metadata carrier. Never load: nil calls retain method bodies.
library ChildProbe;
uses C3ChildStreams,C3ChildValues;
var M:TMovement;B:TBinaryFormation;F:TFormation;S:TSkyItem;X:TBinaryItem;
 C:TCache;T:TTrackNode;W:TWaterItem;E:TExtraItem;Types:array[0..9]of TClass;
begin
 Types[0]:=TMovement;Types[1]:=TBinaryFormation;Types[2]:=TFormation;
 Types[3]:=TSkyItem;Types[4]:=TBinaryItem;Types[5]:=TTrackNode;
 Types[6]:=TWaterItem;Types[7]:=TExtraItem;Types[8]:=TExtraMember;Types[9]:=TExtraMembers;
 M:=nil;B:=nil;F:=nil;M.Load(nil);M.Save(nil);B.Load(nil);B.Save(nil);F.Load(nil);F.Save(nil);
 S:=nil;X:=nil;C:=nil;T:=nil;W:=nil;E:=nil;S.Load(nil);S.Save(nil);X.Load(nil);X.Save(nil);C.Load(nil);
 T.Load(nil);T.Save(nil);W.Save(nil);E.Load(nil);E.Save(nil);
end.

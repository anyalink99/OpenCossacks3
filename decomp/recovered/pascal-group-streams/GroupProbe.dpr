// Compile-only MAP carrier. Never load this DLL: the nil calls retain code.
library GroupProbe;uses C3GroupStreams;var G:TGroup;Types:array[0..1]of TClass;begin Types[0]:=TMember;Types[1]:=TGroup;G:=nil;G.Load(nil,0);G.Save(nil,0);end.

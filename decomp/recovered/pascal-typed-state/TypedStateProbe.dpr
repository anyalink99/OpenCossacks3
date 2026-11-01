library TypedStateProbe;
uses C3TypedState;
procedure Force;var C:TContext;V:TTypeView;N:TParserNode;B:Boolean;CB:TSizeCallback;begin
C:=nil;V:=nil;N:=nil;C.FindArray(V);C.FindClass(V);C.FindClassNameIndex('');C.FindClassName('');C.AddType(V);C.CreateClass('');C.BaseType(V);C.SizeCallback(V);C.PrepareWrite(V,True,B,CB);C.LoadTypes(nil,True);C.SaveArray(V,N);C.SaveClass(V,N);C.ValueSize(V,nil,'',nil,True);C.WriteValue(nil,V,nil,'',nil,True);
C.ReadValue(nil,V,V,nil,'',nil,True,False);end;exports Force;begin end.

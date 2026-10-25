program ListTests;
{$APPTYPE CONSOLE}
uses SysUtils,StorageList;
type TModel=array of Pointer;
 TTracked=class
  Collapse:TStorageList;
  destructor Destroy;override;
 end;
var A,B:TStorageList;Model:TModel;Checks,Round,I,J,K,N,AtIndex,Amount,Destroyed,Compares:Integer;
 Obj,Other:TTracked;Temp:Pointer;Before:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then begin Writeln('failed check ',Checks);Halt(1);end;end;
procedure CheckModel;
var I:Integer;
begin Check(A.Count=Length(Model));for I:=0 to High(Model)do Check(A.Get(I)=Model[I]);end;
function Compare(A,B:Pointer):Integer;
begin Inc(Compares);if Integer(A)<Integer(B)then Result:=-1 else if A=B then Result:=0 else Result:=1;end;
destructor TTracked.Destroy;
begin Inc(Destroyed);if Collapse<>nil then Collapse.Count:=0;inherited;end;
procedure Reset;
begin A.SetCount(0);SetLength(Model,0);end;
begin
 A:=TStorageList.Create;B:=TStorageList.Create;A.GrowAmount:=4;B.GrowAmount:=3;
 Check(Integer(@A.Items)-Integer(A)=8);Check(Integer(@A.Count)-Integer(A)=12);
 Check(Integer(@A.Capacity)-Integer(A)=16);Check(Integer(@A.GrowAmount)-Integer(A)=20);
 Check(Integer(@A.ReleaseOnClear)-Integer(A)=24);
 RandSeed:=20261025;
 for Round:=1 to 100 do begin
  Reset;
  for I:=0 to 24 do begin Temp:=Pointer(Random(12)+1);Check(A.Add(Temp)=I);
   SetLength(Model,I+1);Model[I]:=Temp;end;CheckModel;
  for I:=1 to 8 do begin
   N:=Length(Model);AtIndex:=Random(N+1);Temp:=Pointer(Random(20)+1);
   A.Insert(AtIndex,Temp);SetLength(Model,N+1);
   for J:=N downto AtIndex+1 do Model[J]:=Model[J-1];Model[AtIndex]:=Temp;CheckModel;
  end;
  for I:=1 to 10 do begin N:=Length(Model);AtIndex:=Random(N);Amount:=Random(N-AtIndex+1);
   A.DeleteRange(AtIndex,Amount);for J:=AtIndex to N-Amount-1 do Model[J]:=Model[J+Amount];
   SetLength(Model,N-Amount);CheckModel;if Length(Model)=0 then begin Check(A.Add(Pointer(3))=0);SetLength(Model,1);Model[0]:=Pointer(3);end;
  end;
  N:=Length(Model);A.SetCount(N+5);SetLength(Model,N+5);CheckModel;
  for I:=0 to 12 do begin AtIndex:=Random(A.Count);K:=Random(A.Count);Temp:=Model[AtIndex];
   A.MoveItem(AtIndex,K);if AtIndex<K then for J:=AtIndex to K-1 do Model[J]:=Model[J+1]
    else for J:=AtIndex downto K+1 do Model[J]:=Model[J-1];Model[K]:=Temp;CheckModel;
  end;
  A.Exchange(0,A.Count-1);Temp:=Model[0];Model[0]:=Model[High(Model)];Model[High(Model)]:=Temp;CheckModel;
  for I:=0 to A.Count-1 do if I mod 3=0 then begin A.Put(I,nil);Model[I]:=nil;end;
  A.Pack;K:=0;for I:=0 to High(Model)do if Model[I]<>nil then begin Model[K]:=Model[I];Inc(K);end;
  SetLength(Model,K);CheckModel;
  A.Sort(Compare);
  for I:=0 to High(Model)do for J:=I+1 to High(Model)do if Integer(Model[I])>Integer(Model[J])then begin Temp:=Model[I];Model[I]:=Model[J];Model[J]:=Temp;end;
  CheckModel;
  if A.Count>0 then begin Temp:=A.Last;Check(Temp=Model[High(Model)]);AtIndex:=A.Remove(Temp);
   J:=0;while Model[J]<>Temp do Inc(J);Check(AtIndex=J);for I:=J to High(Model)-1 do Model[I]:=Model[I+1];SetLength(Model,Length(Model)-1);CheckModel;end;
  Check(A.Remove(Pointer($7FFFFFFF))=-1);CheckModel;
  while A.Count>0 do begin Check(A.Pop=Model[High(Model)]);SetLength(Model,Length(Model)-1);end;Check(A.Pop=nil);
  B.SetCount(0);for I:=1 to 5 do B.Push(Pointer(I));Check(A.AddList(B)=0);Check(A.AddList(nil)=0);
  Check(A.AddList(B)=5);for I:=0 to 9 do Check(A.Get(I)=Pointer(I mod 5+1));
  A.Delete(3);Check(A.Count=9);Check(A.Get(3)=Pointer(5));
  A.SetCapacity(2);Check(A.Count=2);Check(A.Capacity=2);
  A.ReleaseOnClear:=False;A.Clear;Check(A.Count=0);Check(A.Capacity=2);
  A.ReleaseOnClear:=True;A.Clear;Check(A.Items=nil);Check(A.Capacity=0);
 end;
 Check(Compares>0);
 Reset;Obj:=TTracked.Create;A.Add(Obj);A.Add(TTracked.Create);Before:=Destroyed;
 A.DeleteAndFree(0);Check(Destroyed=Before+1);Check(A.Count=1);
 Other:=TTracked.Create;Check(A.RemoveAndFree(Other)=-1);Check(Destroyed=Before+1);Other.Free;
 Obj:=TTracked(A.Get(0));Check(A.RemoveAndFree(Obj)=0);Check(A.Count=0);Check(Destroyed=Before+3);
 for I:=1 to 3 do A.Add(TTracked.Create);Before:=Destroyed;A.FreeItems;
 Check(Destroyed=Before+3);Check(A.Count=3);A.SetCount(0);
 Obj:=TTracked.Create;Other:=TTracked.Create;A.Add(Obj);A.Add(Other);
 Temp:=TTracked.Create;TTracked(Temp).Collapse:=A;A.Add(Temp);Before:=Destroyed;A.FreeItems;
 Check(Destroyed=Before+1);Check(A.Count=0);Obj.Free;Other.Free;
 A.Add(TTracked.Create);Before:=Destroyed;A.Clean;Check(A.Count=0);Check(Destroyed=Before+1);
 A.Add(TTracked.Create);Before:=Destroyed;A.CleanAndDestroy;A:=nil;Check(Destroyed=Before+1);
 B.SetCapacity(0);B.Free;
 Writeln('{"status":"passed","checks":',Checks,',"destroyed":',Destroyed,',"compare_calls":',Compares,'}');
end.

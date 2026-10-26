program Pilot;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, GLScene, GLTexture, VectorLists, VectorGeometry, VectorTypes;
var Checks: Integer;
procedure Check(ok: Boolean; const what: string);
begin Inc(Checks); if not ok then raise Exception.Create(what); end;
procedure Near(a,b: Single; const what: string);
begin Check(Abs(a-b)<0.0002,what); end;
procedure TestLists;
var a: TAffineVectorList; v: TVectorList; ints: TIntegerList; bytes: TByteList;
    refs: TSingleList; objects: TList; x: TAffineVector; y: TVector;
    i,n: Integer;
begin
 a:=TAffineVectorList.Create; v:=TVectorList.Create;
 ints:=TIntegerList.Create; bytes:=TByteList.Create;
 refs:=TSingleList.Create; objects:=TList.Create;
 try
  for i:=1 to 100 do begin
   a.Flush; Check(a.Count=0,'affine flush'); a.Capacity:=i+2;
   x[0]:=3; x[1]:=4; x[2]:=0; a.Add(x);
   Check(a.IndexOf(x)=0,'affine index'); a.Normalize; x:=a[0];
   Near(x[0],0.6,'normalized x'); Near(x[1],0.8,'normalized y');
   x[0]:=i; x[1]:=-i; x[2]:=2; a.Translate(x); x:=a[0];
   Near(x[0],i+0.6,'translated x'); Near(x[1],0.8-i,'translated y');
   Near(x[2],2,'translated z');
   v.Flush; n:=v.AddPoint(x); Check(n=0,'point append index'); y:=v[0];
   Near(y[0],x[0],'point x'); Near(y[3],1,'point homogeneous w');
   y[3]:=0; n:=v.Add(y); Check(n=1,'vector append index');
   Near(v[1][3],0,'vector homogeneous w');
   ints.Count:=i; bytes.Count:=i;
   for n:=0 to i-1 do begin ints[n]:=n*7-i; bytes[n]:=(n+i)mod 256; end;
   for n:=0 to i-1 do begin Check(ints[n]=n*7-i,'integer get/put'); Check(bytes[n]=(n+i)mod 256,'byte put'); end;
   refs.Flush; objects.Clear;
   for n:=i downto 1 do begin refs.Add(n); objects.Add(Pointer(n*3)); end;
   if refs.Count>1 then QuickSortLists(0,refs.Count-1,refs,objects);
   for n:=0 to i-1 do begin Near(refs[n],n+1,'quicksort keys'); Check(Integer(objects[n])=(n+1)*3,'quicksort associations'); end;
  end;
 finally objects.Free; refs.Free; bytes.Free; ints.Free; v.Free; a.Free; end;
end;
procedure TestScene;
var parent,child: TGLBaseSceneObject; m: TMatrix; p: TVector; i: Integer;
begin
 parent:=TGLBaseSceneObject.Create(nil);
 try
  Check(parent.Count=0,'empty child count');
  Check(not parent.HasParent,'root parent');
  child:=TGLBaseSceneObject.Create(nil); parent.AddChild(child);
  Check(parent.Count=1,'child count'); Check(parent[0]=child,'child getter');
  Check(child.HasParent,'child parent'); Check(child.Index=0,'child index');
  for i:=1 to 100 do begin
   parent.Position.SetPoint(i,2,3); child.Position.SetPoint(4,5,6);
   m:=parent.Matrix; Near(m[3][0],i,'local translation');
   Near(parent.MatrixAsAddress^[3][1],2,'matrix borrowed address');
   p:=child.AbsolutePosition; Near(p[0],i+4,'world x'); Near(p[1],7,'world y'); Near(p[2],9,'world z');
   p:=child.AbsoluteDirection; Near(p[0],0,'world direction x'); Near(p[2],1,'world direction z');
   p:=child.AbsoluteUp; Near(p[1],1,'world up');
   Near(child.TurnAngle,0,'turn angle'); Near(child.RollAngle,0,'roll angle');
  end;
  parent.DeleteChildren; Check(parent.Count=0,'delete children');
 finally parent.Free; end;
end;
{$IFDEF MODERN_SCENE}
procedure TestTextureCoordinates;
var tex: TGLTexture; s,t: TVector;
begin
 tex:=TGLTexture.Create(nil);
 try
  s:=tex.MappingSCoordinates.AsVector; t:=tex.MappingTCoordinates.AsVector;
  Near(s[0],1,'texture S axis x'); Near(s[1],0,'texture S axis y');
  Near(t[0],0,'native-adapted texture T axis x'); Near(t[1],1,'native-adapted texture T axis y');
  Near(t[2],0,'texture T axis z'); Near(t[3],0,'texture T axis w');
 finally tex.Free; end;
end;
{$ENDIF}
begin
 try TestLists; TestScene;
 {$IFDEF MODERN_SCENE} TestTextureCoordinates; {$ENDIF}
 WriteLn('{"status":"passed","checks":',Checks,'}');
 except on E: Exception do begin WriteLn(E.ClassName,': ',E.Message); Halt(1); end; end;
end.

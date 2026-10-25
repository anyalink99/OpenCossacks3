program Fixtures;
{$APPTYPE CONSOLE}
uses SysUtils,SceneObjects;
var Checks:Integer;
procedure Require(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('fixture assertion failed');end;
var A,B,C:TSceneObjectView;AL,BL:TChildList;AI,BI:array[0..0]of TSceneObjectView;
begin
 A:=TSceneObjectView.Create;B:=TSceneObjectView.Create;C:=TSceneObjectView.Create;
 try
  AI[0]:=B;AL.Items:=PItems(@AI);AL.Count:=1;A.Children:=@AL;
  BI[0]:=C;BL.Items:=PItems(@BI);BL.Count:=1;B.Children:=@BL;
  A.DirtyFlags:=[1,2];B.DirtyFlags:=[];C.DirtyFlags:=[7];
  A.MarkTransformDirty;
  Require(A.DirtyFlags=[1,2]);Require(B.DirtyFlags=[1,2]);Require(C.DirtyFlags=[1,2,7]);
  B.DirtyFlags:=[];C.DirtyFlags:=[];A.SetStateFlag5(True);
  Require(5 in A.StateFlags);Require(B.DirtyFlags=[1,2]);Require(C.DirtyFlags=[1,2]);
  B.DirtyFlags:=[];A.SetStateFlag5(True);Require(B.DirtyFlags=[]);
  A.SetStateFlag5(False);Require(not(5 in A.StateFlags));Require(B.DirtyFlags=[1,2]);
 finally C.Free;B.Free;A.Free;end;
 Writeln('fixture checks: ',Checks);
end.

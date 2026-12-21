unit TestEditorGLFailure;
{ The editor's OpenGL context failed for good after buildings were created and destroyed: the highlight render kept
  a destroyed object in its lists and drew it at its next render, from freed memory; the access violation came
  between glBegin and glEnd. Every destroyed scene object now leaves the highlight lists. Also the buffer of the
  terrain height texture holds the bytes the driver reads with the unpack alignment of 4. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestEditorGLFailure = class(TTestCase)
  published
    procedure TestDestroyedObjectLeavesTheHighlightLists;
    procedure TestOtherObjectsStay;
    procedure TestHeightUploadBytes;
  end;

implementation

uses
  OSWPersistentClasses, OSWScene, XHighlight, XTerrainData;

function NewRender(Materials: Integer): TXHighlightRender;
var
  I: Integer;
begin
  Result := TXHighlightRender.Create(nil);
  Result.FLists.Sub_0089E0F0(Materials);           { as SetMaterialLib does for a library of that many materials }
  for I := 0 to Materials - 1 do
  begin
    Result.FLists.Sub_0089E030(I, TPersistentObjectList.Create);
    TPersistentObjectList(Result.FLists.Sub_0089DF30(I)).FOwnsItems := False;
  end;
end;

procedure TTestEditorGLFailure.TestDestroyedObjectLeavesTheHighlightLists;
var
  R: TXHighlightRender;
  O: TOSWBaseSceneObject;
begin
  R := NewRender(2);
  try
    O := TOSWBaseSceneObject.Create(nil);
    TPersistentObjectList(R.FLists.Sub_0089DF30(0)).Sub_0089DD90(O);
    TPersistentObjectList(R.FLists.Sub_0089DF30(1)).Sub_0089DD90(O);
    R.FRenderCount := 2;
    O.Free;
    AssertEquals('list 0', 0, TPersistentObjectList(R.FLists.Sub_0089DF30(0)).FCount);
    AssertEquals('list 1', 0, TPersistentObjectList(R.FLists.Sub_0089DF30(1)).FCount);
    AssertEquals('render count', 0, R.FRenderCount);
  finally
    R.Free;
  end;
end;

procedure TTestEditorGLFailure.TestOtherObjectsStay;
var
  R: TXHighlightRender;
  A, B: TOSWBaseSceneObject;
begin
  R := NewRender(1);
  A := TOSWBaseSceneObject.Create(nil);
  try
    B := TOSWBaseSceneObject.Create(nil);
    TPersistentObjectList(R.FLists.Sub_0089DF30(0)).Sub_0089DD90(A);
    TPersistentObjectList(R.FLists.Sub_0089DF30(0)).Sub_0089DD90(B);
    R.FRenderCount := 2;
    B.Free;
    AssertEquals('one left', 1, TPersistentObjectList(R.FLists.Sub_0089DF30(0)).FCount);
    AssertTrue('the other object', TPersistentObjectList(R.FLists.Sub_0089DF30(0)).Sub_0089DF30(0) = A);
    AssertEquals('render count', 1, R.FRenderCount);
  finally
    R.Free;
    A.Free;                                          { after the render: nothing to forget any more }
  end;
end;

procedure TTestEditorGLFailure.TestHeightUploadBytes;
begin
  AssertEquals('multiple of 4: tight', 256 * 256, PortHeightUploadBytes(256, 256));
  AssertEquals('257 wide: rows of 260', 260 * 256 + 257, PortHeightUploadBytes(257, 257));
  AssertEquals('one row', 5, PortHeightUploadBytes(5, 1));
end;

initialization
  RegisterTest(TTestEditorGLFailure);
end.

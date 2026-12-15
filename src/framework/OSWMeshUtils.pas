unit OSWMeshUtils;

// Adapted from GLScene MeshUtils.pas, revision 3483 (Mozilla Public License).

interface

uses OSWVectorLists, OSWGeometry, OSWPersistentClasses;

procedure ConvertStripToList(Source, Dest: TIntegerList); overload; // @unbound
procedure ConvertStripToList(Source, Dest: TAffineVectorList); overload; // @addr $4F4FB8
procedure ConvertStripToList(Source: TAffineVectorList; Indices: TIntegerList;
  Dest: TAffineVectorList); overload; // @addr $4F5024 @identity ConvertIndexedStripToList

type
  TSubdivideEdgeEvent = procedure(const IdxA, IdxB, NewIdx: Integer); register;

procedure ConvertIndexedListToList(const data: TAffineVectorList; const indices: TIntegerList; list: TAffineVectorList); // @unbound
function BuildVectorCountOptimizedIndices(const vertices: TAffineVectorList; const normals: TAffineVectorList = nil; const texCoords: TAffineVectorList = nil): TIntegerList; // @unbound
procedure RemapReferences(reference: TAffineVectorList; const indices: TIntegerList); overload; // @unbound
procedure RemapReferences(reference: TIntegerList; const indices: TIntegerList); overload; // @unbound @identity RemapIntegerReferences
procedure RemapAndCleanupReferences(reference: TAffineVectorList; indices: TIntegerList); // @unbound
function RemapIndicesToIndicesMap(remapIndices: TIntegerList): TIntegerList; // @unbound
procedure RemapTrianglesIndices(indices, indicesMap: TIntegerList); // @unbound
procedure RemapIndices(indices, indicesMap: TIntegerList); // @unbound
procedure UnifyTrianglesWinding(indices: TIntegerList); // @unbound
procedure InvertTrianglesWinding(indices: TIntegerList); // @unbound
function BuildNormals(reference: TAffineVectorList; indices: TIntegerList): TAffineVectorList; // @unbound
function BuildNonOrientedEdgesList(triangleIndices: TIntegerList; triangleEdges: TIntegerList = nil; edgesTriangles: TIntegerList = nil): TIntegerList; // @unbound
procedure WeldVertices(vertices: TAffineVectorList; indicesMap: TIntegerList; weldRadius: Single); // @unbound
function StripifyMesh(indices: TIntegerList; maxVertexIndex: Integer; agglomerateLoneTriangles: Boolean = False): TPersistentObjectList; // @unbound
procedure IncreaseCoherency(indices: TIntegerList; cacheSize: Integer); // @unbound
procedure SubdivideTriangles(smoothFactor: Single; vertices: TAffineVectorList; triangleIndices: TIntegerList; normals: TAffineVectorList = nil; onSubdivideEdge: TSubdivideEdgeEvent = nil); // @unbound

implementation

uses SysUtils;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

var
  v0to255Reciproquals: array of Single; // @addr $902EDC

function Get0to255Reciproquals: PFloatVector;
var
  I: Integer;
begin
  if Length(v0to255Reciproquals) <> 256 then
  begin
    SetLength(v0to255Reciproquals, 256);
    for I := 1 to 255 do
      v0to255Reciproquals[I] := 1 / I;
  end;
  Result := PFloatVector(v0to255Reciproquals);
end;

{ @routine $4F4FB8 ConvertStripToList }
procedure ConvertStripToList(Source, Dest: TAffineVectorList);
var
  I: Integer;
  Vertices: PAffineVectorArray;
begin
  Dest.AdjustCapacityToAtLeast(Dest.Count + 3 * (Source.Count - 2));
  Vertices := Source.Data;
  for I := 0 to Source.Count - 3 do
    if (I and 1) = 0 then
      Dest.Add(Vertices^[I], Vertices^[I + 1], Vertices^[I + 2])
    else
      Dest.Add(Vertices^[I + 2], Vertices^[I + 1], Vertices^[I]);
end;
{ @end $4F4FB8 }

procedure ConvertStripToList(Source, Dest: TIntegerList);
var
  I: Integer;
  Indices: PListIntegers;
begin
  Dest.AdjustCapacityToAtLeast(Dest.Count + 3 * (Source.Count - 2));
  Indices := Source.Data;
  for I := 0 to Source.Count - 3 do
    if (I and 1) = 0 then
      Dest.Add(Indices^[I], Indices^[I + 1], Indices^[I + 2])
    else
      Dest.Add(Indices^[I + 2], Indices^[I + 1], Indices^[I]);
end;

{ @routine $4F5024 ConvertIndexedStripToList }
procedure ConvertStripToList(Source: TAffineVectorList; Indices: TIntegerList;
  Dest: TAffineVectorList); // @identity ConvertIndexedStripToList
var
  I: Integer;
  Vertices: PAffineVectorArray;
begin
  Dest.AdjustCapacityToAtLeast(Dest.Count + 3 * (Indices.Count - 2));
  Vertices := Source.Data;
  for I := 0 to Indices.Count - 3 do
    if (I and 1) = 0 then
      Dest.Add(Vertices^[Indices[I + 0]], Vertices^[Indices[I + 1]], Vertices^[Indices[I + 2]])
    else
      Dest.Add(Vertices^[Indices[I + 2]], Vertices^[Indices[I + 1]], Vertices^[Indices[I + 0]]);
end;
{ @end $4F5024 }

procedure ConvertIndexedListToList(const data : TAffineVectorList;
                                   const indices : TIntegerList;
                                   list : TAffineVectorList);
var
   i : Integer;
   indicesList : PListIntegers;
   dataList, listList : PAffineVectorArray;
   oldResetMem : Boolean;
begin


   oldResetMem:=list.GetResetsMemory;
   list.SetResetsMemory(False);

   list.SetCount(indices.Count);

   list.SetResetsMemory(oldResetMem);

   indicesList:=indices.Data;
   dataList:=data.Data;
   listList:=list.Data;

   for i:=0 to indices.Count-1 do
      listList[i]:=dataList[indicesList[i]];
end;


function BuildVectorCountOptimizedIndices(const vertices : TAffineVectorList;
                                          const normals : TAffineVectorList;
                                          const texCoords : TAffineVectorList) : TIntegerList;
var
   i, j, k : Integer;
   found : Boolean;
   hashSize : Integer;
   hashTable : array of TIntegerlist;
   list : TIntegerList;
   verticesList, normalsList, texCoordsList : PAffineVectorArray;
const
   cVerticesPerHashKey = 48;
   cInvVerticesPerHashKey = 1/cVerticesPerHashKey;

   function HashKey(const v : TAffineVector; hashSize : Integer) : Integer;
   begin
      Result:=((    Integer(PListIntegers(@v)^[0])
                xor Integer(PListIntegers(@v)^[1])
                xor Integer(PListIntegers(@v)^[2])) shr 16) and hashSize;
   end;

begin
   Result:=TIntegerList.Create;
   Result.SetCapacity(vertices.Count);

   if Assigned(normals) then begin

      normalsList:=normals.Data
   end else normalsList:=nil;
   if Assigned(texCoords) then begin

      texCoordsList:=texCoords.Data
   end else texCoordsList:=nil;

   verticesList:=vertices.Data;




   // Bucket matching preserves the first index for equal vertices.
   hashSize:=(1 shl MaxInteger(Integer(0), Integer(System.Trunc(OSWGeometry.Log2(vertices.Count*cInvVerticesPerHashKey)))))-1;
   if hashSize<7 then hashSize:=7;
   if hashSize>65535 then hashSize:=65535;
   SetLength(hashTable, hashSize+1);

   for i:=0 to hashSize do begin
      hashTable[i]:=TIntegerList.Create;
      hashTable[i].FGrowthDelta:=cVerticesPerHashKey div 2;
   end;

   if Assigned(texCoordsList) or Assigned(normalsList) then begin
      for i:=0 to vertices.Count-1 do begin
         list:=hashTable[HashKey(verticesList[i], hashSize)];
         found:=False;

         if list.Count>0 then begin
            if Assigned(texCoordsList) then begin
               if Assigned(normalsList) then begin
                  for j:=0 to list.Count-1 do begin
                     k:=list.Data[j];
                     if     VectorEquals(verticesList[k], verticesList[i])
                        and VectorEquals(normalsList[k], normalsList[i])
                        and VectorEquals(texCoordsList[k], texCoordsList[i]) then begin

                        Result.Add(k);
                        found:=True;
                        Break;
                     end;
                  end;
               end else begin
                  for j:=0 to list.Count-1 do begin
                     k:=list.Data[j];
                     if     VectorEquals(verticesList[k], verticesList[i])
                        and VectorEquals(texCoordsList[k], texCoordsList[i]) then begin

                        Result.Add(k);
                        found:=True;
                        Break;
                     end;
                  end;
               end;
            end else begin
               for j:=0 to list.Count-1 do begin
                  k:=list.Data[j];
                  if     VectorEquals(verticesList[k], verticesList[i])
                     and VectorEquals(normalsList[k], normalsList[i]) then begin

                     Result.Add(k);
                     found:=True;
                     Break;
                  end;
               end;
            end;
         end;
         if not found then begin

            list.Add(i);
            Result.Add(i);
         end;
      end;
   end else begin
      for i:=0 to vertices.Count-1 do begin
         list:=hashTable[HashKey(verticesList[i], hashSize)];
         found:=False;

         for j:=0 to list.Count-1 do begin
            k:=list.Data[j];
            if VectorEquals(verticesList[k], verticesList[i]) then begin

               Result.Add(k);
               found:=True;
               Break;
            end;
         end;
         if not found then begin

            list.Add(i);
            Result.Add(i);
         end;
      end;
   end;

   for i:=0 to hashSize do
      hashTable[i].Free;
   SetLength(hashTable, 0);
end;


procedure RemapReferences(reference : TAffineVectorList;
                          const indices : TIntegerList);
var
   i : Integer;
   tag : array of Byte;
   tagList: PListBytes;
   refListI, refListN : PAffineVector;
   indicesList : PListIntegers;
begin

   SetLength(tag, reference.Count);
   indicesList:=indices.Data;
   tagList:=@tag[0];

   for i:=0 to indices.Count-1 do
      tagList^[indicesList[i]]:=1;

   refListI:=@reference.Data[0];
   refListN:=refListI;
   for i:=0 to High(tag) do begin
      if tag[i]<>0 then begin
         if refListN<>refListI then
            refListN^:=refListI^;
         Inc(refListN);
      end;
      Inc(refListI);
   end;
   reference.SetCount((PtrInt(refListN)-PtrInt(@reference.Data[0])) div SizeOf(TAffineVector));
end;


procedure RemapReferences(reference : TIntegerList;
                          const indices : TIntegerList); // @identity RemapIntegerReferences
var
   i, n : Integer;
   tag : array of Byte;
   tagList: PListBytes;
   refList : PListIntegers;
   indicesList : PListIntegers;
begin

   SetLength(tag, reference.Count);
   indicesList:=indices.Data;
   tagList:=@tag[0];

   for i:=0 to indices.Count-1 do
      tagList^[indicesList[i]]:=1;

   n:=0;
   refList:=reference.Data;
   for i:=0 to High(tag) do begin
      if tag[i]<>0 then begin
         if n<>i then
            refList[n]:=refList[i];
         Inc(n);
      end;
   end;
   reference.SetCount(n);
end;


procedure RemapAndCleanupReferences(reference : TAffineVectorList;
                                    indices : TIntegerList);
var
   i, n : Integer;
   tag : array of Integer;
   refList : PAffineVectorArray;
   indicesList : PListIntegers;
begin

   SetLength(tag, reference.Count);
   indicesList:=indices.Data;

   for i:=0 to indices.Count-1 do
      tag[indicesList[i]]:=1;

   n:=0;
   refList:=reference.Data;
   for i:=0 to High(tag) do begin
      if tag[i]<>0 then begin
         tag[i]:=n;
         if n<>i then
            refList[n]:=refList[i];
         Inc(n);
      end;
   end;
   reference.SetCount(n);

   for i:=0 to indices.Count-1 do
      indicesList[i]:=tag[indicesList[i]];
end;


function RemapIndicesToIndicesMap(remapIndices : TIntegerList) : TIntegerList;
var
   i, n : Integer;
   tag : array of Integer;
   remapList, indicesMap : PListIntegers;
begin
   SetLength(tag, remapIndices.Count);

   remapList:=remapIndices.Data;
   for i:=0 to remapIndices.Count-1 do
      tag[remapList[i]]:=1;

   n:=0;
   for i:=0 to remapIndices.Count-1 do begin
      if tag[i]>0 then begin
         tag[i]:=n;
         Inc(n);
      end;
   end;

   Result:=TIntegerList.Create;
   Result.SetCount(remapIndices.Count);
   indicesMap:=Result.Data;
   for i:=0 to Result.Count-1 do
      indicesMap[i]:=tag[remapList[i]];
end;


procedure RemapTrianglesIndices(indices, indicesMap : TIntegerList);
var
   i, k, a, b, c, n : Integer;
begin

   n:=indices.Count;
   i:=0;
   k:=0;
   while i<n do begin
      a:=indicesMap[indices[i]];
      b:=indicesMap[indices[i+1]];
      c:=indicesMap[indices[i+2]];
      if (a<>b) and (b<>c) and (a<>c) then begin
         indices[k]:=a;
         indices[k+1]:=b;
         indices[k+2]:=c;
         Inc(k, 3);
      end;
      Inc(i, 3);
   end;
   indices.SetCount(k);
end;


procedure RemapIndices(indices, indicesMap : TIntegerList);
var
   i : Integer;
   map, ind : PListIntegers;
begin
   ind:=indices.Data;
   map:=indicesMap.Data;
   for i:=0 to indices.Count-1 do
      ind[i]:=map[ind[i]];
end;


procedure UnifyTrianglesWinding(indices : TIntegerList);
var
   nbTris : Integer;
   mark : array of ByteBool;
   triangleStack : TIntegerList;

   procedure TestRewind(a, b : Integer);
   var
      i, n : Integer;
      x, y, z : Integer;
   begin
      i:=indices.Count-3;
      n:=nbTris-1;
      while i>0 do begin
         if not mark[n] then begin
            x:=indices[i];
            y:=indices[i+1];
            z:=indices[i+2];
            if ((x=a) and (y=b)) or ((y=a) and (z=b)) or ((z=a) and (x=b)) then begin
               indices.Exchange(i, i+2);
               mark[n]:=True;
               triangleStack.Push(n);
            end else if ((x=b) and (y=a)) or ((y=b) and (z=a)) or ((z=b) and (x=a)) then begin
               mark[n]:=True;
               triangleStack.Push(n);
            end;
         end;
         Dec(i, 3);
         Dec(n);
      end;
   end;

   procedure ProcessTriangleStack;
   var
      n, i : Integer;
   begin
      while triangleStack.Count>0 do begin

         n:=triangleStack.Pop;
         i:=n*3;
         mark[n]:=True;

         TestRewind(indices[i+0], indices[i+1]);
         TestRewind(indices[i+1], indices[i+2]);
         TestRewind(indices[i+2], indices[i+0]);
      end;
   end;

var
   n : Integer;
begin
   nbTris:=indices.Count div 3;
   SetLength(mark, nbTris);

   triangleStack:=TIntegerList.Create;
   try
      triangleStack.SetCapacity(nbTris div 4);

      for n:=0 to nbTris-1 do begin
         if mark[n] then Continue;
         triangleStack.Push(n);
         ProcessTriangleStack;
      end;
   finally
      triangleStack.Free;
   end;
end;


procedure InvertTrianglesWinding(indices : TIntegerList);
var
   i : Integer;
begin

   i:=indices.Count-3;
   while i>=0 do begin
      indices.Exchange(i, i+2);
      Dec(i, 3);
   end;
end;


function BuildNormals(reference : TAffineVectorList;
                      indices : TIntegerList) : TAffineVectorList;
var
   i, n, k : Integer;
   normalsCount : array of Byte;
   v : TAffineVector;
   refList, resultList : PAffineVectorArray;
   indicesList : PListIntegers;
   reciproquals : PFloatVector;
begin
   Result:=TAffineVectorList.Create;
   Result.SetCount(reference.Count);
   SetLength(normalsCount, reference.Count);
   refList:=reference.Data;
   indicesList:=indices.Data;
   resultList:=Result.Data;

   i:=0; while i<indices.Count do begin
      v:=CalcPlaneNormal(refList[indicesList[i]],
                         refList[indicesList[i+1]],
                         refList[indicesList[i+2]]);
      for n:=i to i+2 do begin
         k:=indicesList[n];
         AddVector(resultList[k], v);
         Inc(normalsCount[k]);
      end;
      Inc(i, 3);
   end;

   reciproquals:=Get0to255reciproquals;
   for i:=0 to reference.Count-1 do
      ScaleVector(resultList[i], reciproquals[normalsCount[i]]);
end;


function BuildNonOrientedEdgesList(triangleIndices : TIntegerList;
                                   triangleEdges : TIntegerList;
                                   edgesTriangles : TIntegerList) : TIntegerList;
const
   cEdgesHashMax = 127;
var
   edgesHash : array [0..cEdgesHashMax] of TIntegerList;
   curTri : Integer;
   edges : TIntegerList;

   function ProcessEdge(a, b : Integer) : Integer;
   var
      i, n : Integer;
      hashKey : Integer;
      edgesList, iList : PListIntegers;
      hashList : TIntegerList;
   begin
      if a>=b then begin
         i:=a;
         a:=b;
         b:=i;
      end;
      hashKey:=(a xor b) and cEdgesHashMax;
      hashList:=edgesHash[hashKey];
      edgesList:=edges.Data;
      iList:=hashList.Data;
      for i:=0 to hashList.Count-1 do begin
         n:=iList[i];
         if (edgesList[n]=a) and (edgesList[n+1]=b) then begin
            Result:=n;
            Exit;
         end;
      end;
      Result:=edges.Count;
      hashList.Add(Result);
      edges.Add(a, b);
   end;

   function ProcessEdge2(a, b : Integer) : Integer;
   var
      n : Integer;
      hashKey : Integer;
      edgesList : PListIntegers;
      iList, iListEnd : PInteger;
      hashList : TIntegerList;
   begin
      if a>=b then begin
         n:=a;
         a:=b;
         b:=n;
      end;
      hashKey:=(a xor (b shl 1)) and cEdgesHashMax;
      edgesList:=edges.Data;
      hashList:=edgesHash[hashKey];
      iList:=@hashList.Data[0];
      iListEnd:=@hashList.Data[hashList.Count];
      while PtrUInt(iList)<PtrUInt(iListEnd) do begin
         n:=iList^;
         if (edgesList[n]=a) and (edgesList[n+1]=b) then begin
            edgesTriangles[n+1]:=curTri;
            Result:=n;
            Exit;
         end;
         Inc(iList);
      end;
      Result:=edges.Count;
      hashList.Add(Result);
      edges.Add(a, b);
      edgesTriangles.Add(curTri, -1);
   end;

var
   j, k : Integer;
   triIndicesList : PListIntegers;
begin
   Result:=TIntegerList.Create;
   Result.SetCapacity(1024);
   Result.FGrowthDelta:=1024;
   if Assigned(triangleEdges) then
      triangleEdges.SetCount(triangleIndices.Count);
   if Assigned(edgesTriangles) then
      edgesTriangles.SetCount(0);

   k:=(triangleIndices.Count div (cEdgesHashMax+1))+128;
   for j:=0 to High(edgesHash) do begin
      edgesHash[j]:=TIntegerList.Create;
      edgesHash[j].SetCapacity(k);
   end;

   curTri:=0;
   triIndicesList:=triangleIndices.Data;
   edges:=Result;
   if Assigned(triangleEdges) then begin
      if Assigned(edgesTriangles) then begin
         while curTri<triangleIndices.Count do begin
            triangleEdges[curTri  ]:=ProcessEdge2(triIndicesList[curTri  ], triIndicesList[curTri+1]);
            triangleEdges[curTri+1]:=ProcessEdge2(triIndicesList[curTri+1], triIndicesList[curTri+2]);
            triangleEdges[curTri+2]:=ProcessEdge2(triIndicesList[curTri+2], triIndicesList[curTri  ]);
            Inc(curTri, 3);
         end;
      end else begin
         while curTri<triangleIndices.Count do begin
            triangleEdges[curTri  ]:=ProcessEdge(triIndicesList[curTri  ], triIndicesList[curTri+1]);
            triangleEdges[curTri+1]:=ProcessEdge(triIndicesList[curTri+1], triIndicesList[curTri+2]);
            triangleEdges[curTri+2]:=ProcessEdge(triIndicesList[curTri+2], triIndicesList[curTri  ]);
            Inc(curTri, 3);
         end;
      end;
   end else begin
      if Assigned(edgesTriangles) then begin
         while curTri<triangleIndices.Count do begin
            ProcessEdge2(triIndicesList[curTri  ], triIndicesList[curTri+1]);
            ProcessEdge2(triIndicesList[curTri+1], triIndicesList[curTri+2]);
            ProcessEdge2(triIndicesList[curTri+2], triIndicesList[curTri  ]);
            Inc(curTri, 3);
         end;
      end else begin
         while curTri<triangleIndices.Count do begin
            ProcessEdge(triIndicesList[curTri  ], triIndicesList[curTri+1]);
            ProcessEdge(triIndicesList[curTri+1], triIndicesList[curTri+2]);
            ProcessEdge(triIndicesList[curTri+2], triIndicesList[curTri  ]);
            Inc(curTri, 3);
         end;
      end;
   end;

   for j:=0 to High(edgesHash) do
      edgesHash[j].Free;
end;


procedure IncreaseCoherency(indices : TIntegerList; cacheSize : Integer);
var
   i, n, maxVertex, bestCandidate, bestScore, candidateIdx, lastCandidate : Integer;
   trisOfVertex : array of TIntegerList;
   candidates : TIntegerList;
   indicesList : PListIntegers;
begin

   maxVertex:=indices.MaxInteger;
   SetLength(trisOfVertex, maxVertex+1);
   for i:=0 to High(trisOfVertex) do
      trisOfVertex[i]:=TIntegerList.Create;
   candidates:=TIntegerList.Create;
   indicesList:=PListIntegers(indices.Data);

   i:=0;
   while i<indices.Count do begin
      trisOfVertex[indicesList[i+0]].Add(i);
      trisOfVertex[indicesList[i+1]].Add(i);
      trisOfVertex[indicesList[i+2]].Add(i);
      Inc(i, 3);
   end;

   i:=0;
   while i<indices.Count do begin
      n:=i-cacheSize;
      if n<0 then n:=0;
      candidates.SetCount(0);
      while n<i do begin
         candidates.Add(trisOfVertex[indicesList[n]]);
         Inc(n);
      end;
      bestCandidate:=-1;
      if candidates.Count>0 then begin
         candidateIdx:=0;
         bestScore:=0;
         candidates.Sort;
         lastCandidate:=candidates.Data[0];
         for n:=1 to candidates.Count-1 do begin
            if candidates.Data[n]<>lastCandidate then begin
               if n-candidateIdx>bestScore then begin
                  bestScore:=n-candidateIdx;
                  bestCandidate:=lastCandidate;
               end;
               lastCandidate:=candidates.Data[n];
               candidateIdx:=n;
            end;
         end;
         if candidates.Count-candidateIdx>bestScore then
            bestCandidate:=lastCandidate;
      end;
      if bestCandidate>=0 then begin
         trisOfVertex[indicesList[i+0]].Remove(i);
         trisOfVertex[indicesList[i+1]].Remove(i);
         trisOfVertex[indicesList[i+2]].Remove(i);
         trisOfVertex[indicesList[bestCandidate+0]].Remove(bestCandidate);
         trisOfVertex[indicesList[bestCandidate+1]].Remove(bestCandidate);
         trisOfVertex[indicesList[bestCandidate+2]].Remove(bestCandidate);
         trisOfVertex[indicesList[i+0]].Add(bestCandidate);
         trisOfVertex[indicesList[i+1]].Add(bestCandidate);
         trisOfVertex[indicesList[i+2]].Add(bestCandidate);
         indices.Exchange(bestCandidate+0, i+0);
         indices.Exchange(bestCandidate+1, i+1);
         indices.Exchange(bestCandidate+2, i+2);
      end else begin
         trisOfVertex[indicesList[i+0]].Remove(i);
         trisOfVertex[indicesList[i+1]].Remove(i);
         trisOfVertex[indicesList[i+2]].Remove(i);
      end;
      Inc(i, 3);
   end;

   candidates.Free;
   for i:=0 to High(trisOfVertex) do
      trisOfVertex[i].Free;
end;


procedure WeldVertices(vertices : TAffineVectorList;
                       indicesMap : TIntegerList;
                       weldRadius : Single);
var
   i, j, n, k : Integer;
   pivot : PAffineVector;
   sum : TAffineVector;
   wr2 : Single;
   mark : packed array of ByteBool;
begin
   indicesMap.SetCount(vertices.Count);
   SetLength(mark, vertices.Count);
   wr2:=Sqr(weldRadius);

   i:=0;
   k:=0;
   while i<vertices.Count do begin
      if not mark[i] then begin
         pivot:=@vertices.Data[i];
         indicesMap[i]:=k;
         n:=0;
         j:=vertices.Count-1;
         while j>i do begin
            if not mark[j] then begin
               if VectorDistance2(pivot^, vertices.Data[j])<=wr2 then begin
                  if n=0 then begin
                     sum:=VectorAdd(pivot^, vertices.Data[j]);
                     n:=2;
                  end else begin
                     AddVector(sum, vertices.Data[j]);
                     Inc(n);
                  end;
                  indicesMap[j]:=k;
                  mark[j]:=True;
               end;
            end;
            Dec(j);
         end;
         if n>0 then
            vertices.Data[i]:=VectorScale(sum, 1/n);
         Inc(k);
      end;
      Inc(i);
   end;

   k:=0;
   for i:=0 to vertices.Count-1 do begin
      if not mark[i] then begin
         vertices.Data[k]:=vertices.Data[i];
         Inc(k);
      end;
   end;
   vertices.SetCount(k);
end;


function StripifyMesh(indices : TIntegerList; maxVertexIndex : Integer;
                      agglomerateLoneTriangles : Boolean) : TPersistentObjectList;
var
   accountedTriangles : array of ByteBool;
   vertexTris : array of TIntegerList;
   indicesList : PListIntegers;
   indicesCount : Integer;
   currentStrip : TIntegerList;
   nextTriangle, nextVertex : Integer;

   function FindTriangleWithEdge(vertA, vertB : Integer) : Boolean;
   var
      i, n : Integer;
      p : PListIntegers;
      list : TIntegerList;
   begin
      Result:=False;
      list:=vertexTris[vertA];
      for n:=0 to list.Count-1 do begin
         i:=list.Data[n];
         if not (accountedTriangles[i]) then begin
            p:=@indicesList[i];
            if (p[0]=vertA) and (p[1]=vertB) then begin
               Result:=True;
               nextVertex:=p[2];
               nextTriangle:=i;
               Break;
            end else if (p[1]=vertA) and (p[2]=vertB) then begin
               Result:=True;
               nextVertex:=p[0];
               nextTriangle:=i;
               Break;
            end else if (p[2]=vertA) and (p[0]=vertB) then begin
               Result:=True;
               nextVertex:=p[1];
               nextTriangle:=i;
               Break;
            end;
         end;
      end;

   end;

   procedure BuildStrip(vertA, vertB : Integer);
   var
      vertC : Integer;
   begin
      currentStrip.Add(vertA, vertB);
      repeat
         vertC:=nextVertex;
         currentStrip.Add(vertC);
         accountedTriangles[nextTriangle]:=True;
         if not FindTriangleWithEdge(vertB, vertC) then Break;
         currentStrip.Add(nextVertex);
         accountedTriangles[nextTriangle]:=True;
         vertB:=nextVertex;
         vertA:=vertC;
      until not FindTriangleWithEdge(vertB, vertA);
   end;

var
   i, n, triangle : Integer;
   loneTriangles : TIntegerList;
begin

   Result:=TPersistentObjectList.Create;

   indicesList:=indices.Data;
   indicesCount:=indices.Count;

   SetLength(vertexTris, maxVertexIndex+1);
   for i:=0 to High(vertexTris) do
      vertexTris[i]:=TIntegerList.Create;
   n:=0;
   triangle:=0;
   for i:=0 to indicesCount-1 do begin
      vertexTris[indicesList[i]].Add(triangle);
      if n=2 then begin
         n:=0;
         Inc(triangle, 3);
      end else Inc(n);
   end;

   // Triangle references are offsets into the index list.
   SetLength(accountedTriangles, indicesCount);
   if agglomerateLoneTriangles then begin
      loneTriangles:=TIntegerList.Create;
      Result.Add(loneTriangles);
   end else loneTriangles:=nil;
   i:=0; while i<indicesCount do begin
      if not accountedTriangles[i] then begin
         accountedTriangles[i]:=True;
         if FindTriangleWithEdge(indicesList[i+1], indicesList[i]) then begin
            currentStrip:=TIntegerList.Create;
            currentStrip.Add(indicesList[i+2]);
            BuildStrip(indicesList[i], indicesList[i+1]);
         end else if FindTriangleWithEdge(indicesList[i+2], indicesList[i+1]) then begin
            currentStrip:=TIntegerList.Create;
            currentStrip.Add(indicesList[i]);
            BuildStrip(indicesList[i+1], indicesList[i+2]);
         end else if FindTriangleWithEdge(indicesList[i], indicesList[i+2]) then begin
            currentStrip:=TIntegerList.Create;
            currentStrip.Add(indicesList[i+1]);
            BuildStrip(indicesList[i+2], indicesList[i]);
         end else begin
            if agglomerateLoneTriangles then
               currentStrip:=loneTriangles
            else currentStrip:=TIntegerList.Create;
            currentStrip.Add(indicesList[i], indicesList[i+1], indicesList[i+2]);
         end;
         if currentStrip<>loneTriangles then
            Result.Add(currentStrip);
      end;
      Inc(i, 3);
   end;

   for i:=0 to High(vertexTris) do
      vertexTris[i].Free;
end;


procedure SubdivideTriangles(smoothFactor : Single;
                             vertices : TAffineVectorList;
                             triangleIndices : TIntegerList;
                             normals : TAffineVectorList;
                             onSubdivideEdge : TSubdivideEdgeEvent);
var
   i, a, b, c, nv : Integer;
   edges : TIntegerList;
   triangleEdges : TIntegerList;
   p, n : TAffineVector;
   f : Single;
begin

   triangleEdges:=TIntegerList.Create;
   try
      edges:=BuildNonOrientedEdgesList(triangleIndices, triangleEdges);
      try
         nv:=vertices.Count;

         i:=0;
         while i<edges.Count do begin
            a:=edges[i];
            b:=edges[i+1];
            p:=VectorLerp(vertices[a], vertices[b], 0.5);
            if Assigned(normals) then begin
               n:=VectorNormalize(VectorLerp(normals[a], normals[b], 0.5));
               normals.Add(n);
               if smoothFactor<>0 then begin
                  f:=0.25*smoothFactor*VectorDistance(vertices[a], vertices[b])
                     *(1-VectorDotProduct(normals[a], normals[b]));
                  if VectorDotProduct(normals[a], VectorSubtract(vertices[b], vertices[a]))
                     +VectorDotProduct(normals[b], VectorSubtract(vertices[a], vertices[b]))>0 then
                     f:=-f;
                  CombineVector(p, n, f);
               end;
            end;
            if Assigned(onSubdivideEdge) then
               onSubdivideEdge(a, b, vertices.Add(p))
            else vertices.Add(p);
            Inc(i, 2);
         end;

         i:=triangleIndices.Count-3;
         while i>=0 do begin
            a:=nv+triangleEdges[i+0] div 2;
            b:=nv+triangleEdges[i+1] div 2;
            c:=nv+triangleEdges[i+2] div 2;
            triangleIndices.Add(triangleIndices[i+0], a, c);
            triangleIndices.Add(a, triangleIndices[i+1], b);
            triangleIndices.Add(b, triangleIndices[i+2], c);
            triangleIndices[i+0]:=a;
            triangleIndices[i+1]:=b;
            triangleIndices[i+2]:=c;
            Dec(i, 3);
         end;
      finally
         edges.Free;
      end;
   finally
      triangleEdges.Free;
   end;
end;

// @unit-initialization $4F5128
// @unit-finalization $4F50E8
end.

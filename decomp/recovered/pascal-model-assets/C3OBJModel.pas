unit C3OBJModel;
{ Adapted from GLScene GLFileObj (c)2000 Marian Aldenhoevel, GLScene license.
  Historical reference is a seed; the original game byte proof selects adaptations. }
{$C-}{$R-}
interface
uses Classes,SysUtils,C3MeshNative,C3MeshGeometry,C3MeshGL,C3ImportNative,
 C3ModelMeshABI,C3OBJText,C3OBJModelABI;
type
 TOBJModelFile=class(TObjVectorFile)
 public
  FSourceStream:TStream;FBuffer,FLine:String;FLineNo:Integer;FEof:Boolean;FBufPos:Integer;
  procedure ReadLine;procedure Error(const Msg:String);
  procedure CalcMissingOBJNormals(Mesh:TModelMesh);
  procedure LoadFromStream(aStream:TStream);override;
  procedure SaveToStream(aStream:TStream);override;
 end;
type
   TOBJFGMode=(objfgmmPolygons,objfgmmTriangleStrip);

   TOBJGroup = class (TObjNormalFG)
       public
         FMode:TOBJFGMode;
         FName:string;
         FPolygonVertices:TIntegerList;
         FCurrentVertexCount:integer;
         FShowNormals:boolean;
         procedure PolygonComplete; { Current polygon completed. Adds FCurrentVertexCount
                                      to FPolygonVertices and sets the variable to 0 }

         procedure SetMode(aMode:TOBJFGMode);

       public
         constructor CreateOwned(aOwner : TFaceGroups); override;


         procedure Add(VertexIdx,NormalIdx,TexCoordIdx:Integer);
         procedure BuildList(var mrci : TRenderContextInfo); override;
         procedure AddToTriangles(aList : TModelVectorList;
                                  aTexCoords : TModelVectorList = nil;
                                  aNormals : TModelVectorList = nil); override;
         function TriangleCount : Integer; override;

         property Mode:TOBJFGMode read FMode write SetMode;
         property Name:string read FName write FName;
         property PolygonVertices:TIntegerList read FPolygonVertices;
         property ShowNormals:boolean read FShowNormals write FShowNormals;
       end;

implementation
procedure TOBJModelFile.ReadLine;begin C3OBJText.TOBJVectorFile(Self).ReadLine;end;
procedure TOBJModelFile.Error(const Msg:String);begin C3OBJText.TOBJVectorFile(Self).Error(Msg);end;
constructor TOBJGroup.CreateOwned(aOwner:TFaceGroups);
begin
  inherited CreateOwned(aOwner);
  FMode:=objfgmmTriangleStrip;
  //FShowNormals:=True;
end;

procedure TOBJGroup.Add(VertexIdx,NormalIdx,TexCoordIdx:Integer);
begin
  inherited Add(VertexIdx,NormalIdx,TexCoordIdx);
  inc(FCurrentVertexCount);
end;

procedure TOBJGroup.PolygonComplete;
begin
  Assert(FMode=objfgmmPolygons,'PolygonComplete may only be called for Facegroups with Mode=objfgmmPolygons.');
  FPolygonVertices.Add(FCurrentVertexCount);
  FCurrentVertexCount:=0;
end;

procedure TOBJGroup.SetMode(aMode:TOBJFGMode);
begin
  if aMode=FMode then exit;
  Assert(VertexIndices.Count=0,'Decide on the mode before adding vertices.');
  FMode:=aMode;
  if FMode=objfgmmPolygons
    then FPolygonVertices:=TIntegerList.Create
    else
      begin
        FPolygonVertices.Free;
        FPolygonVertices:=NIL;
      end;
end;

procedure TOBJGroup.BuildList(var mrci : TRenderContextInfo);
var
   VertexPool:PVectorArray;
   NormalPool:PVectorArray;
   TexCoordPool:PVectorArray;

  procedure BuildPolygons;
  var Polygon,Index,j,idx:Integer;
      N:TAffineVector;
  begin
    { Build it. Ignoring texture-coordinates and normals that are missing. }
    Index:=0; { Current index into the Index-Lists. }
    { For every Polygon }
    for Polygon:=0 to FPolygonVertices.Count-1 do
      begin
        glBegin(GL_POLYGON);
        { For every Vertex in the current Polygon }
          for j:=0 to FPolygonVertices[Polygon]-1 do begin
              idx:=NormalIndices.List[Index];
              if idx>=0 then glNormal3fv(@NormalPool[idx]);

              if Assigned(TexCoordPool) then begin
                 idx:=TexCoordIndices.List[Index];
                 if idx>=0 then glTexCoord2fv(@TexCoordPool[idx]);
              end;

              glVertex3fv(@VertexPool[VertexIndices.List[Index]]);
              Inc(Index);
          end;
        glEnd;
      end;

    { Visible normals, rather moronic and mainly for debugging. }
    if FShowNormals then
      begin
        Index:=0;
        for Polygon:=0 to FPolygonVertices.Count-1 do
          begin
            { For every Vertex in the current Polygon }
            for j:=0 to FPolygonVertices[Polygon]-1 do
              begin
                idx:=NormalIndices.List[Index];
                if idx<>-1 then
                  begin
                    glBegin(GL_LINES);
                    glVertex3fv(@VertexPool[VertexIndices.List[Index]]);
                      N:=VectorAdd(VertexPool[VertexIndices.List[Index]],VectorScale(NormalPool[idx],0.1));
                      glVertex3fv(@N);
                    glEnd;
                  end;
                inc(Index);
              end;
          end;
      end;
  end;

  procedure BuildTriangleStrip;
  (*
  begin
    TModelMesh(TFaceGroups(Owner).Owner).DeclareArraysToOpenGL(False);
    glDrawElements(GL_TRIANGLE_STRIP,VertexIndices.Count,
                   GL_UNSIGNED_INT,VertexIndices.List);
  end;
  *)
  var Index,idx:Integer;
  begin
    { Build it. Ignoring texture-coordinates and normals that are missing. }
    glBegin(GL_TRIANGLE_STRIP);
    for Index:=0 to VertexIndices.Count-1 do
        begin
          idx:=NormalIndices.List[Index];
          if idx<>-1 then glNormal3fv(@NormalPool[idx]);

          if Assigned(TexCoordPool) then begin
             idx:=TexCoordIndices.List[Index];
             if idx<>-1 then xglTexCoord2fv(@TexCoordPool[idx]);
          end;

          glVertex3fv(@VertexPool[VertexIndices.List[Index]]);
        end;
    glEnd;
  end;

begin
  Assert(    ((TexCoordIndices.Count=0) or (VertexIndices.Count<=TexCoordIndices.Count))
         and (VertexIndices.Count<=NormalIndices.Count),
         'Number of Vertices does not match number of Normals or Texture coordinates.');

  { Shorthand notations. }
  VertexPool:=TModelMesh(TFaceGroups(Owner).Owner).Vertices.List;
  NormalPool:=TModelMesh(TFaceGroups(Owner).Owner).Normals.List;
  if TexCoordIndices.Count=0 then
     TexCoordPool:=nil
  else TexCoordPool:=TModelMesh(TFaceGroups(Owner).Owner).TexCoords.List;

  case FMode of
    objfgmmPolygons :      BuildPolygons;
    objfgmmTriangleStrip : BuildTriangleStrip;
  end;
end;

// AddToTriangles
//
procedure TOBJGroup.AddToTriangles(aList : TModelVectorList;
                                                        aTexCoords : TModelVectorList = nil;
                                                        aNormals : TModelVectorList = nil);
var
   i, j, n, n0 : Integer;
   vertexList, texCoordList, normalsList : TModelVectorList;
begin
   vertexList:=TModelMesh(TFaceGroups(Owner).Owner).Vertices;
   texCoordList:=TModelMesh(TFaceGroups(Owner).Owner).TexCoords;
   normalsList:=TModelMesh(TFaceGroups(Owner).Owner).Normals;
   case FMode of
      objfgmmPolygons : begin
         n:=0;
         for i:=0 to FPolygonVertices.Count-1 do begin
            n0:=n;
            for j:=0 to FPolygonVertices[i]-1 do begin
               if j>1 then begin
                  TVList(aList).Add(TVList(vertexList)[VertexIndices[n0]],
                            TVList(vertexList)[VertexIndices[n-1]],
                            TVList(vertexList)[VertexIndices[n]]);
                  if Assigned(aTexCoords) then begin
                     if texCoordList.Count>0 then
                        TVList(aTexCoords).Add(TVList(texCoordList)[VertexIndices[n0]],
                                       TVList(texCoordList)[VertexIndices[n-1]],
                                       TVList(texCoordList)[VertexIndices[n]])
                     else aTexCoords.AddNulls(3);
                  end;
                  if Assigned(aNormals) then begin
                     if normalsList.Count>0 then
                        TVList(aNormals).Add(TVList(normalsList)[VertexIndices[n0]],
                                     TVList(normalsList)[VertexIndices[n-1]],
                                     TVList(normalsList)[VertexIndices[n]])
                     else aNormals.AddNulls(3);
                  end;
               end;
               Inc(n);
            end;
         end;
      end;
      objfgmmTriangleStrip : begin
         ConvertIndexedStrip(vertexList, VertexIndices, aList);
         n:=(VertexIndices.Count-2)*3;
         if Assigned(aTexCoords) then begin
            if texCoordList.Count>0 then
               ConvertIndexedStrip(texCoordList, VertexIndices, aTexCoords)
            else aTexCoords.AddNulls(n);
         end;
         if Assigned(aNormals) then begin
            if normalsList.Count>0 then
               ConvertIndexedStrip(normalsList, VertexIndices, aNormals)
            else aNormals.AddNulls(n);
         end;
      end;
   else
      Assert(False);
   end;
end;

// TriangleCount
//
function TOBJGroup.TriangleCount : Integer;
var
   i : Integer;
begin
   case FMode of
      objfgmmPolygons : begin
         Result:=0;
         for i:=0 to FPolygonVertices.Count-1 do begin
            Result:=Result+FPolygonVertices[i]-2;
         end;
      end;
      objfgmmTriangleStrip : begin
         Result:=VertexIndices.Count-2;
         if Result<0 then Result:=0;
      end;
   else
      Result:=0;
      Assert(False);
   end;
end;

// ------------------
// ------------------ TOBJModelFile ------------------
// ------------------

// CalcMissingOBJNormals
//
procedure TOBJModelFile.CalcMissingOBJNormals(mesh : TModelMesh);
var
   vertexPool : PVectorArray;
   n : TAffineVector;
   p : array [1..3] of PAffineVector;
   face, index : Integer;
   fg : TOBJGroup;

   procedure DoCalcNormal;
   var
      idx : Integer;
   begin
      idx:=TOBJGroup(Mesh.FaceGroups[Face]).NormalIndices.List[Index];
      if idx<0 then begin
         n:=PlaneNormal(p[1]^, p[2]^, p[3]^);
         idx:=TVList(Mesh.Normals).Add(n);
         TOBJGroup(Mesh.FaceGroups[Face]).NormalIndices.List[Index]:=idx;
      end;
   end;

   procedure CalcForPolygons;
   var
      polygon, firstVertexIndex, j : Integer;
   begin
      with FG do begin
         { Walk the polygons and calculate normals for those vertices that
           are missing. }
         Index:=0; { Current index into the Index-List of this Facegroup. }

         { For every Polygon }
         for Polygon:=0 to FPolygonVertices.Count-1 do begin
            { Init }
            FirstVertexIndex:=Index;
            FillChar(p,SizeOf(p),0);
            { Last Vertex in this polygon }
            p[2]:=@VertexPool[VertexIndices.List[Index+FPolygonVertices[Polygon]-1]];
            { First Vertex in this polygon }
            p[3]:=@VertexPool[VertexIndices.List[Index]];
            { For every Vertex in the current Polygon but the last. }
            for j:=0 to FPolygonVertices[Polygon]-2 do begin
               Move(p[2],p[1],2*SizeOf(PAffineVector));
               p[3]:=@VertexPool[VertexIndices.List[Index+1]];
               DoCalcNormal;
               Inc(Index);
            end;

            { For the last vertex use the first as partner to span the plane. }
            Move(p[2],p[1],2*SizeOf(PAffineVector));
            p[3]:=@VertexPool[VertexIndices.List[FirstVertexIndex]];
            DoCalcNormal;
            inc(Index);
         end; { of for FPolygonVertices }
      end; { of with Facegroup }
   end;

   procedure CalcForTriangleStrip;
   begin
   end;

begin
   { Shorthand notations. }
   VertexPool:=Mesh.Vertices.List;

   for Face:=0 to Mesh.FaceGroups.Count-1 do begin
      FG:=TOBJGroup(Mesh.FaceGroups[Face]);
      case FG.Mode of
         objfgmmPolygons :      CalcForPolygons;
         objfgmmTriangleStrip : CalcForTriangleStrip;
      end;
   end;
end;

// LoadFromStream
//
procedure TOBJModelFile.LoadFromStream(aStream:TStream);
var
   hv : TVector;
   av : TAffineVector;
   mesh : TModelMesh;
   faceGroup : TOBJGroup;
   faceGroupNames : TStringList;

   procedure ReadHomogeneousVector;
   { Read a vector with a maximum of 4 elements from the current line. }
   var
      i, c : Integer;
      f : String;
   begin
      FillChar(hv, SizeOf(hv), 0);
      i:=0;
      while (FLine<>'') and (i<4) do begin
         f:=NextToken(FLine, ' ');
         Val(f, hv[i], c);
         if c<>0 then
            Error(Format('''%s'' is not a valid floating-point constant.', [f]));
         Inc(i);
      end;
   end;

   procedure ReadAffineVector;
   { Read a vector with a maximum of 3 elements from the current line. }
   var
      i, c : integer;
      f : String;
   begin
      FillChar(av,SizeOf(av),0);
      i:=0;
      while (FLine<>'') and (i<3) do begin
         f:=NextToken(FLine, ' ');
         Val(f, av[i], c);
         if c<>0 then
            Error(Format('''%s'' is not a valid floating-point constant.',[f]));
         inc(i);
      end;
   end;

   procedure SetCurrentFaceGroup(aName : String; const matlName : String);
   var
      i : Integer;
   begin
      i:=faceGroupNames.IndexOf(aName);
      if i>=0 then begin
         faceGroup:=TOBJGroup(faceGroupNames.Objects[i]);
         if faceGroup.MaterialName<>matlName then begin
            aName:=aName+'-'+matlName;
            i:=faceGroupNames.IndexOf(aName);
            if i>=0 then begin
               faceGroup:=TOBJGroup(faceGroupNames.Objects[i]);
               if faceGroup.MaterialName<>matlName then
                  faceGroup:=nil;
            end;
         end;
      end;

      if (faceGroup=nil) or (faceGroup.Name<>aName)
            or (faceGroup.PolygonVertices.Count>0)
            or (faceGroup.MaterialName<>matlName) then begin
         faceGroup:=TOBJGroup.CreateOwned(Mesh.FaceGroups);
         faceGroup.FName:=aName;
         faceGroup.Mode:=objfgmmPolygons;
         faceGroup.MaterialName:=matlName;
         faceGroupNames.AddObject(aName, faceGroup);
      end;
   end;

   procedure AddFaceVertex(faceVertices : String);
   var
      s : String;
      vIdx, tIdx, nIdx : Integer;

      function GetIndex(Count : Integer) : Integer;
      begin
         s:=NextToken(FaceVertices, '/');
         Result:=StrToIntDef(s, 0);
         if Result=0 then
            Result:=-1 // Missing
         else if Result<0 then begin
            { Relative, make absolute. "-1" means last, "-2" second last. }
            Result:=Count+Result
         end else begin
            { Absolute, correct for zero-base. }
            Dec(Result);
         end;
      end;

   begin
      vIdx:=GetIndex(mesh.Vertices.Count);
      tIdx:=GetIndex(mesh.TexCoords.Count);
      nIdx:=GetIndex(mesh.Normals.Count);

      faceGroup.Add(vIdx, nIdx, tIdx);
   end;

   procedure ReadFace(const curMtlName : String);
   var
      faceVertices : String;
   begin
      if FLine<>'' then begin
         if not Assigned(FaceGroup) then
            SetCurrentFaceGroup('', curMtlName);
         try
            while FLine<>'' do begin
               faceVertices:=NextToken(FLine, ' ');
               AddFaceVertex(faceVertices);
            end;
         finally
            FaceGroup.PolygonComplete;
         end;
      end;
   end;

   procedure ReadTriangleStripContinued;
   var
      faceVertices : String;
   begin
      if faceGroup=nil then
         Error('q-line without preceding t-line.');
      while FLine<>'' do begin
         FaceVertices:=NextToken(FLine, ' ');
         AddFaceVertex(FaceVertices);
      end;
   end;

   procedure ReadTriangleStrip;
   begin
      { Start a new Facegroup, mode=triangle strip }
      faceGroup:=TOBJGroup.CreateOwned(Mesh.FaceGroups);
      faceGroup.Mode:=objfgmmTriangleStrip;
      { The rest is the same as for continuation of a strip. }
      ReadTriangleStripContinued;
   end;

   function GetOrAllocateMaterial(const libName, matName:String):String;
   begin Result:=MaterialService(TImportVectorFile(Self),libName,matName);end;

var
   command, objMtlFileName, curMtlName : String;
{$IFDEF STATS}
   t0, t1, t2 : Integer;
{$ENDIF}
begin
   {$IFDEF STATS}
   t0:=GetTickCount;
   {$ENDIF}

   FEof:=False;
   FSourceStream:=aStream;
   FLineNo:=0;
   objMtlFileName:='';
   curMtlName:='';

   mesh:=TModelMesh.CreateOwned(Owner.MeshObjects);
   mesh.Mode:=momFaceGroups;

   faceGroupNames:=TStringList.Create;
   faceGroupNames.Duplicates:=dupAccept;
   faceGroupNames.Sorted:=True;
   try

      faceGroup:=nil;

      while not FEof do begin
         ReadLine;
         if FLine='' then
            Continue; { Skip blank line }
         if FLine[1] in ['#', '$'] then
            Continue; { Skip comment and alternate comment }

         command:=AnsiUpperCase(NextToken(FLine, ' '));

         if command='V' then begin
            ReadHomogeneousVector;
            TVList(Mesh.Vertices).Add(hv[0], hv[1], hv[2]);
         end else if command='VT' then begin
            ReadAffineVector;
            TVList(Mesh.TexCoords).Add(av[0], av[1], 0);
         end else if command='VN' then begin
            ReadAffineVector;
            TVList(Mesh.Normals).Add(av[0], av[1], av[2]);
         end else if command='VP' then begin
            { Parameter Space Vertex: Ignore }
         end else if command='G' then begin
            { Only the first name on the line, multiple groups not supported. }
            SetCurrentFaceGroup(NextToken(FLine, ' '), curMtlName);
         end else if command='F' then begin
            ReadFace(curMtlName);
         end else if command='O' then begin
            { Object Name:  Ignore }
         end else if command='MTLLIB' then begin
            objMtlFileName:=NextToken(FLine, ' ');
         end else if command='USEMTL' then begin
            curMtlName:=GetOrAllocateMaterial(objMtlFileName, NextToken(FLine, ' '));
            if faceGroup=nil then SetCurrentFaceGroup('',curMtlName)
            else SetCurrentFaceGroup(faceGroup.Name,curMtlName);
         end else if command='S' then begin
            { Smooth Group: Ignore }
         end else if command='T' then begin
            ReadTriangleStrip;
         end else if command='Q' then begin
            ReadTriangleStripContinued;
         end else Error('Unsupported Command '''+command+'''');
      end;

      SortByMaterial(mesh.FaceGroups);

      {$IFDEF STATS}
      t1:=GetTickCount;
      {$ENDIF}

      CalcMissingOBJNormals(mesh);

      {$IFDEF STATS}
      t2:=GetTickCount;
      ShowMessage(Format('TOBJModelFile Loaded in %dms'#13+
                         #13+
                         '    %dms spent reading'#13+
                         '    %dms spent calculating normals'#13+
                         '    %d Geometric Vertices'#13+
                         '    %d Texture Vertices'#13+
                         '    %d Normals'#13+
                         '    %d FaceGroups/Strips',
                         [t2-t0,
                          t1-t0,
                          t2-t1,
                          Mesh.Vertices.Count,
                          Mesh.TexCoords.Count,
                          Mesh.Normals.Count,
                          Mesh.FaceGroups.Count]));
      {$ENDIF}
   finally
      faceGroupNames.Free;
   end;
end;

procedure TOBJModelFile.SaveToStream(aStream:TStream);
var Mesh:TModelMesh;
    OldDecimalSeparator:char;

  procedure Write(s:string);
  begin
    if s<>'' then aStream.Write(s[1],Length(s));
  end;

  procedure WriteLn(s:string);
  begin
    Write(s);
    Write(#13#10);
  end;

  procedure WriteHeader;
  begin
    WriteLn('# OBJ-File exported by One Small Engine');
    WriteLn('');
  end;

  procedure WriteVertices;
  var s:string;
      i:integer;
  begin
    WriteLn(Format('# %d Vertices:',[Mesh.Vertices.Count]));
    with Mesh.Vertices do
      for i:=0 to Count-1 do
        begin
          s:=Format('v %g %g %g',[List[i][0],List[i][1],List[i][2]]);
          Writeln(s);
        end;
    WriteLn('');
  end;

  procedure WriteNormals;
  var s:string;
      i:integer;
  begin
    WriteLn(Format('# %d Normals:',[Mesh.Normals.Count]));
    with Mesh.Normals do
      for i:=0 to Count-1 do
        begin
          s:=Format('vn %g %g %g',[List[i][0],List[i][1],List[i][2]]);
          Writeln(s);
        end;
    WriteLn('');
  end;

  procedure WriteTexCoords;
  var s:string;
      i,n,j:integer;
      fg:TFaceGroup;
  begin
    if Mesh.TexCoords.Count>0 then begin
      WriteLn(Format('# %d Texture-Coordinates:',[Mesh.TexCoords.Count]));
      with Mesh.TexCoords do
        for i:=0 to Count-1 do begin
          s:=Format('vt %g %g',[List[i][0],List[i][1]]);
          WriteLn(s);
        end;
      WriteLn('');
    end else if Mesh.FaceGroups.Count>0 then begin
      n:=0;
      for i:=0 to Mesh.FaceGroups.Count-1 do
        if Mesh.FaceGroups[i] is TModelFaceGroup then
          n:=n+TModelFaceGroup(Mesh.FaceGroups[i]).TexCoords.Count;
      WriteLn(Format('# %d Texture-Coordinates:',[n]));
      for i:=0 to Mesh.FaceGroups.Count-1 do begin
        fg:=Mesh.FaceGroups[i];
        if fg is TModelFaceGroup then
          for j:=0 to TModelFaceGroup(fg).TexCoords.Count-1 do begin
            s:=Format('vt %g %g',[TModelFaceGroup(fg).TexCoords.List[j][0],TModelFaceGroup(fg).TexCoords.List[j][1]]);
            WriteLn(s);
          end;
      end;
      WriteLn('');
    end;
  end;

  procedure WriteOBJFaceGroup(aFaceGroup:TOBJGroup);
  var vIdx,nIdx,tIdx:integer;
      i,Index,Polygon:integer;
      Line,t:string;
  begin
    with aFaceGroup do
      begin
        if Name=''
          then Writeln('g')
          else WriteLn('g '+Name);
        Index:=0;
        for Polygon:=0 to PolygonVertices.Count-1 do
          begin
            Line:='f ';
            for i:=1 to PolygonVertices[Polygon] do
              begin
                vIdx:=VertexIndices[Index]+1;
                nIdx:=NormalIndices[Index]+1;
                tIdx:=TexCoordIndices[Index]+1;
                t:=IntToStr(vIdx)+'/';
                if tIdx=-1 then t:=t+'/' else t:=t+IntToStr(tIdx)+'/';
                if nIdx=-1 then t:=t+'/' else t:=t+IntToStr(nIdx)+'/';
                Line:=Line+Copy(t,1,length(t)-1)+' ';
                inc(Index);
              end;
            Writeln(Line);
          end;
      end;
    Writeln('');
  end;

   procedure WriteIndexTexCoordList(fg : TModelFaceGroup);
   var
      i, n : Integer;
   begin
      case fg.Mode of
        fgmmTriangles :
        Begin
          Writeln('g');
          n:=fg.VertexIndices.Count-3;
          i:=0; while i<=n do begin
             Writeln(Format('f %d/%0:d %d/%1:d %d/%2:d',
                            [fg.VertexIndices[i]+1,
                             fg.VertexIndices[i+1]+1,
                             fg.VertexIndices[i+2]+1]));
             Inc(i, 3);
          End;
        End;
        fgmmTriangleFan :
        Begin
          Writeln('g');
          Write('f ');
          n:=fg.VertexIndices.Count-1;
          i:=0; while i<=n do begin
             If i<n then
               Write(Format('%d/%0:d ',[fg.VertexIndices[i]+1]))
             else
               Writeln(Format('%d/%0:d',[fg.VertexIndices[i]+1]));
             Inc(i);
          End;
        End;
        fgmmTriangleStrip :
        Begin
          Writeln('g');
          n:=fg.VertexIndices.Count-3;
          i:=0; while i<=n do begin
             Writeln(Format('f %d/%0:d %d/%1:d %d/%2:d',
                            [fg.VertexIndices[i]+1,
                             fg.VertexIndices[i+1]+1,
                             fg.VertexIndices[i+2]+1]));

             Inc(i);
          End;
        End;
      end;
   end;

   procedure WriteFaceGroups;
   var
      i : Integer;
      fg : TObject;
   begin
      for i:=0 to Mesh.FaceGroups.Count-1 do begin
         fg:=Mesh.FaceGroups[i];
         if fg is TOBJGroup then
            WriteOBJFaceGroup(TOBJGroup(fg))
         else if fg is TModelFaceGroup then
            WriteIndexTexCoordList(TModelFaceGroup(fg));
      end;
   end;

begin

  Assert(Owner.MeshObjects.Count<=1,'Only single meshes supported.');

  OldDecimalSeparator:=DecimalSeparator;
  DecimalSeparator:='.';
  { Better not call anything that wants the system-locale intact
    from this block }
  try
    WriteHeader;

    if Owner.MeshObjects.Count>0 then
      begin
        Mesh:=TModelMesh(Owner.MeshObjects[0]);

        WriteVertices;
        WriteNormals;
        WriteTexCoords;

        WriteFaceGroups;
      end;
  finally
    DecimalSeparator:=OldDecimalSeparator;
  end;
end;


end.

unit TestVectorFormats;
{ The model formats of the game are registered by the initialization of their units (OSWFile*). The skinned
  unit models (.oss) had no registration: spawning a unit in the editor failed with "Unknown file extension (oss)"
  and the unit, left without meshes, crashed the drawing.
  The building and ship models (.osm) were loaded with as many zero vertices and indices again in front of their
  data and drew nothing. A skinned mesh without tangent lists drawn under a tangent-space shader crashed. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorFileObjects, OSWFileOSS, OSWFileOSM, OSWFile3DS, OSWFileObj,
  OSWFileLWO, OSWState, FileOSM;

type
  TTestVectorFormats = class(TTestCase)
  published
    procedure TestModelFormatsRegistered;
    procedure TestEveryModelOfTheActorsHasAFormat;
    procedure TestOSMModelLoadsItsData;
    procedure TestSkinnedMeshWithoutTangentsDrawsPlain;
    procedure TestEveryModelOfTheGameLoads;
  end;

implementation

procedure TTestVectorFormats.TestModelFormatsRegistered;

  procedure Check(const FileName: String; AClass: TVectorFileClass);
  begin
    AssertTrue(FileName, Sub_004F7094.Sub_004F722C(FileName) = AClass);
  end;

begin
  Check('units\a.oss', TOSWOSSVectorFile);
  Check('buildings\b.osm', TOSWOSMVectorFile);
  Check('c.3ds', TOSW3DSVectorFile);
  Check('d.obj', TOSWOBJVectorFile);
  Check('e.lwo', TOSWLWOVectorFile);
end;

{ the model files the actor descriptions of the game name (data\actors\**\*.actor, text) }
procedure TTestVectorFormats.TestEveryModelOfTheActorsHasAFormat;
var
  Dir: String;
  Exts: TStringList;
  Files: Integer;

  procedure ScanText(const S: String);
  var
    I, J: Integer;
    E: String;
  begin
    I := 1;
    while I <= Length(S) do
    begin
      if (S[I] = '.') and (I > 1) and (S[I - 1] in ['A'..'Z', 'a'..'z', '0'..'9', '_']) then
      begin
        J := I + 1;
        while (J <= Length(S)) and (S[J] in ['A'..'Z', 'a'..'z', '0'..'9']) do Inc(J);
        E := LowerCase(Copy(S, I + 1, J - I - 1));
        if (E = 'osm') or (E = 'oss') or (E = 'md2') or (E = 'smd') or (E = 'ssm') or (E = '3ds') then
          if Exts.IndexOf(E) < 0 then Exts.Add(E);
        I := J;
      end
      else
        Inc(I);
    end;
  end;

  procedure Scan(const Path: String);
  var
    R: TSearchRec;
    L: TStringList;
  begin
    if FindFirst(Path + '*', faAnyFile, R) = 0 then
    try
      repeat
        if (R.Name = '.') or (R.Name = '..') then Continue;
        if (R.Attr and faDirectory) <> 0 then
          Scan(Path + R.Name + PathDelim)
        else if SameText(ExtractFileExt(R.Name), '.actor') then
        begin
          L := TStringList.Create;
          try
            L.LoadFromFile(Path + R.Name);
            ScanText(L.Text);
            Inc(Files);
          finally
            L.Free;
          end;
        end;
      until FindNext(R) <> 0;
    finally
      FindClose(R);
    end;
  end;

var
  I: Integer;
begin
  Dir := GetEnvironmentVariable('OC3_GAME_DIR');
  if (Dir = '') or not DirectoryExists(Dir + PathDelim + 'data' + PathDelim + 'actors') then
    Exit;                                                         { skipped without the game's files }
  Exts := TStringList.Create;
  try
    Files := 0;
    Scan(IncludeTrailingPathDelimiter(Dir) + 'data' + PathDelim + 'actors' + PathDelim);
    AssertTrue('actor files found', Files > 0);
    for I := 0 to Exts.Count - 1 do
      try
        Sub_004F7094.Sub_004F722C('x.' + Exts[I]);
      except
        on E: Exception do
          Fail('models .' + Exts[I] + ' named by the actors: ' + E.Message);
      end;
  finally
    Exts.Free;
  end;
end;

{ a building of the game (.osm): the loaded mesh has exactly the vertices and triangle corners of the file }
procedure TTestVectorFormats.TestOSMModelLoadsItsData;
var
  Dir, FileName: String;
  Mesh: TOSWBaseMesh;
  VF: TOSWOSMVectorFile;
  Ref: TFileOSM;
  S: TStream;
  MO: TMeshObject;
  FG: TFGVertexIndexList;
  I, NonZero: Integer;
begin
  Dir := GetEnvironmentVariable('OC3_GAME_DIR');
  FileName := IncludeTrailingPathDelimiter(Dir) + 'data' + PathDelim + 'actors' + PathDelim + 'buildings' +
    PathDelim + 'commoneur' + PathDelim + 'eurgol.osm';
  if (Dir = '') or not FileExists(FileName) then
    Exit;                                                         { skipped without the game's files }
  Ref := TFileOSM.Create;
  S := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  try
    Ref.Sub_00550448(S);
  finally
    S.Free;
  end;
  Mesh := TOSWBaseMesh.Create(nil);
  try
    VF := TOSWOSMVectorFile.Create(Mesh);
    S := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
    try
      VF.LoadFromStream(S);
    finally
      S.Free;
      VF.Free;
    end;
    AssertEquals('mesh objects', 1, Mesh.Sub_00509C98.Count);
    MO := Mesh.Sub_00509C98.Sub_004FB2F0(0);
    AssertTrue('the file has vertices', Ref.FVertexCount > 0);
    AssertEquals('vertices', Ref.FVertexCount, MO.FVertices.Count);
    FG := TFGVertexIndexList(MO.FFaceGroups.Sub_00509074(0));
    AssertEquals('triangle corners', Ref.FTriangleCount * 3, FG.FVertexIndices.Count);
    NonZero := 0;
    for I := 0 to FG.FVertexIndices.Count - 1 do
      if FG.FVertexIndices.Sub_004AA618(I) <> 0 then Inc(NonZero);
    AssertTrue('the triangles use more than vertex 0', NonZero > FG.FVertexIndices.Count div 2);
  finally
    Ref.Free;
    Mesh.Free;
  end;
end;

{ every model of the game (.osm, .oss under data): the loader reads it without an error, reads it to its end
  (no record of the wrong size) and makes a mesh with vertices and triangles }
procedure TTestVectorFormats.TestEveryModelOfTheGameLoads;
var
  Failures: TStringList;
  Count: Integer;

  procedure Check(const FileName: String);
  var
    Mesh: TOSWBaseMesh;
    VF: TVectorFile;
    S: TStream;
    MO: TMeshObject;
  begin
    Inc(Count);
    Mesh := TOSWBaseMesh.Create(nil);
    try
      if SameText(ExtractFileExt(FileName), '.osm') then
        VF := TOSWOSMVectorFile.Create(Mesh)
      else
        VF := TOSWOSSVectorFile.Create(Mesh);
      S := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
      try
        try
          VF.LoadFromStream(S);
          if S.Position <> S.Size then
            Failures.Add(Format('%s: read %d of %d bytes', [FileName, S.Position, S.Size]))
          else if Mesh.Sub_00509C98.Count = 0 then
            Failures.Add(FileName + ': no mesh')
          else
          begin
            MO := Mesh.Sub_00509C98.Sub_004FB2F0(0);
            if (MO.FVertices.Count = 0) or (MO.FFaceGroups.Count = 0) then
              Failures.Add(FileName + ': no vertices or faces');
          end;
        except
          on E: Exception do
            Failures.Add(FileName + ': ' + E.ClassName + ' ' + E.Message);
        end;
      finally
        S.Free;
        VF.Free;
      end;
    finally
      Mesh.Free;
    end;
  end;

  procedure Scan(const Dir: String);
  var
    R: TSearchRec;
    Ext: String;
  begin
    if FindFirst(Dir + '*', faAnyFile, R) = 0 then
    try
      repeat
        if (R.Name = '.') or (R.Name = '..') then
          Continue;
        if (R.Attr and faDirectory) <> 0 then
          Scan(Dir + R.Name + PathDelim)
        else
        begin
          Ext := LowerCase(ExtractFileExt(R.Name));
          if (Ext = '.osm') or (Ext = '.oss') then
            Check(Dir + R.Name);
        end;
      until FindNext(R) <> 0;
    finally
      FindClose(R);
    end;
  end;

var
  Dir: String;
begin
  Dir := GetEnvironmentVariable('OC3_GAME_DIR');
  if (Dir = '') or not DirectoryExists(Dir + PathDelim + 'data') then
    Exit;                                                         { skipped without the game's files }
  Failures := TStringList.Create;
  try
    Count := 0;
    Scan(IncludeTrailingPathDelimiter(Dir) + 'data' + PathDelim);
    AssertTrue('models found', Count > 100);
    if Failures.Count > 0 then
      Fail(Format('%d of %d models: ', [Failures.Count, Count]) + Copy(Failures.Text, 1, 2000));
  finally
    Failures.Free;
  end;
end;

procedure TTestVectorFormats.TestSkinnedMeshWithoutTangentsDrawsPlain;
var
  M: TSkinnedMeshObject;
begin
  M := TSkinnedMeshObject.Create;
  try
    AssertFalse('no tangent lists: the plain drawing', SkinnedMeshUsesTangents(M, [0, 1]));
    M.Sub_004F8DEC;                                               { the tangent lists of a TangentSpace actor }
    AssertTrue('with tangent lists under a tangent-space shader', SkinnedMeshUsesTangents(M, [0, 1]));
    AssertFalse('with tangent lists, no tangent-space shader', SkinnedMeshUsesTangents(M, [1]));
  finally
    M.Free;
  end;
end;

initialization
  RegisterTest(TTestVectorFormats);
end.

unit TestSaves;
{ Saves (.map) and replays (.rep): round trips of the parts on constructed data, and the bytes the port wrote
  differently from the original (found with tools/port/saves.py, formats in tools/port/SAVES.md). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Graphics, fpcunit, testregistry, OSWVectorTypes, OSWSerializer, ValueReader,
  XStateMachine, XRecordPackage,
  XRecordManager, XResource, XProject, XWallConstructor, OSWZipFile, D7Bitmap, OC3FrameMarker,
  XGameObject, XCollisionInertia;

type
  TTestSaves = class(TTestCase)
  private
    FStream: TMemoryStream;
    function Hex: AnsiString;
    function SavedProjectShell(Kind: TXGameMapType): TXProject;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestStringBytes;
    procedure TestSectionTests;
    procedure TestSkipToSection;
    procedure TestParserRoundTrip;
    procedure TestStateStackRoundTrip;
    procedure TestReplaySectionRoundTrip;
    procedure TestReplaySectionBytes;
    procedure TestWallTag;
    procedure TestWallListIsRead;
    procedure TestPictureHeader;
    procedure TestHeaderVersion;
    procedure TestCounterHeldForThePicture;
    procedure TestArchivesOfTheOriginal;
    procedure TestPushOfOverlappingObjects;
  end;

implementation

procedure TTestSaves.SetUp;
begin
  FStream := TMemoryStream.Create;
end;

procedure TTestSaves.TearDown;
begin
  FStream.Free;
end;

function TTestSaves.Hex: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to FStream.Size - 1 do
    Result := Result + IntToHex((PByte(FStream.Memory) + I)^, 2);
end;

{ a project object without its constructor (no window, no OpenGL): only the fields the tested parts read }
function TTestSaves.SavedProjectShell(Kind: TXGameMapType): TXProject;
begin
  Result := TXProject(TXProject.NewInstance);
  Result.FGameMapType := Kind;
end;

procedure TTestSaves.TestStringBytes;
begin
  ValueReader.Sub_00846A88(FStream, 'ab');
  ValueReader.Sub_00846A88(FStream, '');
  AssertEquals('Integer length, characters', '02000000616200000000', Hex);
  FStream.Position := 0;
  AssertEquals('ab', ValueReader.Sub_00846A44(FStream));
  AssertEquals('', ValueReader.Sub_00846A44(FStream));
  AssertEquals(FStream.Size, FStream.Position);
end;

procedure TTestSaves.TestSectionTests;
begin
  ValueReader.Sub_00846A88(FStream, 'GameMapBegin');
  FStream.Position := 0;
  AssertFalse('another section', ValueReader.Sub_00846B40(FStream, 'GameMapEnd', True));
  AssertEquals('the position stays', 0, FStream.Position);
  AssertTrue('looked at', ValueReader.Sub_00846B40(FStream, 'GameMapBegin', False));
  AssertEquals('the position stays', 0, FStream.Position);
  AssertTrue('read', ValueReader.Sub_00846B40(FStream, 'GameMapBegin', True));
  AssertEquals('behind the marker', FStream.Size, FStream.Position);
end;

procedure TTestSaves.TestSkipToSection;
const
  cJunk: array[0..4] of Byte = (1, 2, 3, 4, 5);
begin
  FStream.Write(cJunk, SizeOf(cJunk));
  ValueReader.Sub_00846A88(FStream, 'GameMapEnd');
  FStream.Position := 0;
  AssertTrue('found', ValueReader.Sub_00846C40(FStream, 'GameMapEnd'));
  AssertEquals('behind the marker', FStream.Size, FStream.Position);
end;

procedure TTestSaves.TestParserRoundTrip;
var
  A, B: TOSWParserStruct;
  First: AnsiString;
begin
  A := TOSWParserStruct.Create(nil);
  B := TOSWParserStruct.Create(nil);
  try
    A.Sub_008971C4('name', 'r');
    A.Sub_008970B0('count', -7);
    A.Sub_008971C4('group.inner', '');
    A.Sub_008982D4(FStream);
    First := Hex;
    FStream.Position := 0;
    AssertTrue(B.Sub_008983A4(FStream));
    AssertEquals('all read', FStream.Size, FStream.Position);
    AssertEquals('r', B.Sub_00896BAC('name', 'no'));
    AssertEquals(-7, B.Sub_00896A8C('count', 0));
    AssertEquals('', B.Sub_00896BAC('group.inner', 'no'));
    FStream.Clear;
    B.Sub_008982D4(FStream);
    AssertEquals('the same bytes again', First, Hex);
  finally
    B.Free;
    A.Free;
  end;
end;

procedure TTestSaves.TestStateStackRoundTrip;
var
  A, B: TXStateMachineStack;
  First: AnsiString;
begin
  A := TXStateMachineStack.Create;
  B := TXStateMachineStack.Create;
  try
    A.Sub_00865534('Speed', '1.5');
    A.Sub_00865534('Text', 'a'#13#10'b');
    A.Sub_00866120.Sub_008971C4('key', 'value');
    A.Sub_008658DC(FStream, nil);
    First := Hex;
    AssertEquals('two items, parser present, no arguments', '02000100', Copy(First, 1, 8));
    FStream.Position := 0;
    B.Sub_00865A2C(FStream, nil);
    AssertEquals('all read', FStream.Size, FStream.Position);
    AssertEquals(2, B.Count);
    FStream.Clear;
    B.Sub_008658DC(FStream, nil);
    AssertEquals('the same bytes again', First, Hex);
  finally
    B.Free;
    A.Free;
  end;
end;

procedure TTestSaves.TestReplaySectionRoundTrip;
var
  Prj: TXProject;
  A, B: TXRecordManager;
  P: TXPackageWriter;
  First: AnsiString;
  T: Single;
begin
  Prj := SavedProjectShell(TXGameMapType(1));
  A := TXRecordManager.Create(Prj);
  B := TXRecordManager.Create(Prj);
  try
    A.FField0680 := 40.4813;
    P := XRecordPackage.Sub_005B3D08;
    P.Sub_005B4544($4B1);
    P.Sub_005B4774(123456);
    P.Sub_005B47B0('player1');
    AssertTrue('recorded', A.Sub_00735E30(P));
    A.FField0680 := 41.25;
    P := XRecordPackage.Sub_005B3D08;
    P.Sub_005B4544($4B2);
    P.Sub_005B4838(9);
    AssertTrue('recorded', A.Sub_00735E30(P));
    A.Sub_00735D44(FStream);
    First := Hex;
    FStream.Position := 0;
    B.Sub_00735C04(FStream);
    AssertEquals('all read', FStream.Size, FStream.Position);
    AssertEquals('game time', 41.25, B.FField0680, 0);
    AssertEquals('packages', 2, B.FField0684.Count);
    T := 40.4813;
    AssertEquals('the time stamp is the bits of a Single', PLongWord(@T)^,
      TXPackage(B.FField0684.Sub_0089DF30(0)).FTag);
    TXPackage(B.FField0684.Sub_0089DF30(0)).Sub_005B4084(0);
    AssertEquals(123456, TXPackage(B.FField0684.Sub_0089DF30(0)).Sub_005B415C);
    FStream.Clear;
    B.Sub_00735D44(FStream);
    AssertEquals('the same bytes again', First, Hex);
    { a replay: the time of the record is kept aside and the game starts at 0 }
    Prj.FGameMapType := TXGameMapType(2);
    FStream.Position := 0;
    B.Sub_00735C04(FStream);
    AssertEquals('starts at 0', 0, B.FField0680, 0);
    AssertEquals('end of the record', 41.25, PDouble(@B.FField0604)^, 0);
  finally
    B.Free;
    A.Free;
    Prj.FreeInstance;
  end;
end;

procedure TTestSaves.TestReplaySectionBytes;
var
  Prj: TXProject;
  A: TXRecordManager;
begin
  Prj := SavedProjectShell(TXGameMapType(1));
  A := TXRecordManager.Create(Prj);
  try
    A.FField0680 := 2;
    A.Sub_00735D44(FStream);
    { the value of a node without one is the character 0, also in the original's files }
    AssertEquals('an empty record: parser (name, value, no children), time, version 1, range -512..512, 96 zero '
      + 'bytes, no packages', '00000000' + '0100000000' + '00000000' + '0000000000000040' +
      '01000000' + '000000C4' + '00000044'
      + StringOfChar('0', 192) + '00000000', Hex);
  finally
    A.Free;
    Prj.FreeInstance;
  end;
end;

procedure TTestSaves.TestWallTag;
var
  W: TXWallConstructor;
  S: AnsiString;
begin
  { the port wrote (and expected) 'EXT.' }
  W := TXWallConstructor.Create;
  try
    W.Sub_00746D94(FStream);
    S := Hex;
    AssertEquals('tag EXT.0, version 1, no walls', '05000000' + '4558542E30' + '01000000' + '00000000',
      Copy(S, Length(S) - 33, 34));
  finally
    W.Free;
  end;
end;

procedure TTestSaves.TestWallListIsRead;
var
  W: TXWallConstructor;
  Prj: TXProject;
  P: TAffineVector;
begin
  { a section of the original with one wall; its block type is unknown here, so the wall is dropped, but it must be
    read: with the wrong tag the port left the whole list in the stream }
  W := TXWallConstructor.Create;
  Prj := SavedProjectShell(TXGameMapType(1));
  Prj.FResource := TXResource(TXResource.NewInstance);
  try
    W.Sub_00746D94(FStream);
    FStream.Size := FStream.Size - 4;
    FStream.Position := FStream.Size;
    ValueReader.Sub_00846C28(FStream, 1);
    ValueReader.Sub_00846A88(FStream, 'no such block');
    P[0] := 1; P[1] := 2; P[2] := 3;
    FStream.Write(P, 12);
    FStream.Write(P, 12);
    W.FProject := Prj;
    FStream.Position := 0;
    W.Sub_00747194(FStream);
    AssertEquals('all read', FStream.Size, FStream.Position);
  finally
    W.Free;
    Prj.FResource.FreeInstance;
    Prj.FreeInstance;
  end;
end;

procedure TTestSaves.TestPictureHeader;
var
  B, C: Graphics.TBitmap;
begin
  B := Graphics.TBitmap.Create;
  C := Graphics.TBitmap.Create;
  try
    B.PixelFormat := pf24bit;
    B.SetSize(4, 2);
    B.Canvas.Brush.Color := RGBToColor(1, 2, 3);
    B.Canvas.FillRect(0, 0, 4, 2);
    SaveBitmapD7(B, FStream);
    { the header of the original's pictures (its size and dimensions apart): no resolution, no colours }
    AssertEquals('424D' + '4E000000' + '00000000' + '36000000' + '28000000' + '04000000' + '02000000' + '0100' + '1800'
      + '00000000' + '18000000' + '00000000' + '00000000' + '00000000' + '00000000', Copy(Hex, 1, 108));
    AssertEquals('blue, green, red', '030201', Copy(Hex, 109, 6));
    FStream.Position := 0;
    C.LoadFromStream(FStream);
    AssertEquals(4, C.Width);
    AssertEquals('all read', FStream.Size, FStream.Position);
  finally
    C.Free;
    B.Free;
  end;
end;

procedure TTestSaves.TestHeaderVersion;
begin
  { this program has no version resource either; the port wrote the version of the game data (2.2.3) }
  AssertEquals('OSWMap13.Map.Ver[0.0]Build.Ver[2.0.0.1199]Core.Ver[1]',
    Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]));
end;

procedure TTestSaves.TestCounterHeldForThePicture;
var
  Was: Boolean;
begin
  AssertFalse('painted normally', OverlayHeld);
  Was := FpsCounterOn;
  FpsCounterOn := True;
  OverlayHeld := True;
  try
    FrameMarkerPaint(0);   { must return at once: there is no OpenGL context here }
  finally
    OverlayHeld := False;
    FpsCounterOn := Was;
  end;
end;

{ OC3_ZIP_DIR: a folder of saves the original wrote as zip archives (saves.py play original NAME --zip). Each entry is
  unpacked, packed again with the port's code and compared with the stored bytes, then the whole file. }
procedure TTestSaves.TestArchivesOfTheOriginal;
var
  Dir, Data, Stored: AnsiString;
  R: TSearchRec;
  Z: TZipFile;
  Original, Again: TMemoryStream;
  I, Count: Integer;
  T0, T1, T2: QWord;
  Raw, Packed_: Int64;
  Stamp: LongWord;
begin
  Dir := GetEnvironmentVariable('OC3_ZIP_DIR');
  if Dir = '' then
    Exit;
  Count := 0;
  Raw := 0;
  Packed_ := 0;
  if FindFirst(Dir + '/*.map', faAnyFile, R) = 0 then
  try
    repeat
      Z := TZipFile.Create;
      Original := TMemoryStream.Create;
      Again := TMemoryStream.Create;
      try
        Original.LoadFromFile(Dir + '/' + R.Name);
        Original.Position := 0;
        if not OSWZipFile.Sub_004A1340(Original) then
          Continue;
        Z.Sub_004A0A78(Original);
        for I := 0 to Z.Sub_004A1330 - 1 do
        begin
          Stored := Z.Files[I].CompressedData;
          Stamp := Z.Files[I].CommonFileHeader.LastModFileTimeDate;
          T0 := GetTickCount64;
          Data := Z.Sub_004A0D74(I);
          T1 := GetTickCount64;
          Z.Sub_004A0F60(I, PAnsiChar(Data), Length(Data));
          T2 := GetTickCount64;
          AssertEquals(R.Name + ': packed size', Length(Stored), Length(Z.Files[I].CompressedData));
          AssertTrue(R.Name + ': packed bytes', Stored = Z.Files[I].CompressedData);
          Z.Files[I].CommonFileHeader.LastModFileTimeDate := Stamp;
          Z.CentralDirectory[I].CommonFileHeader.LastModFileTimeDate := Stamp;
          Inc(Count);
          Inc(Raw, Length(Data));
          Inc(Packed_, Length(Stored));
          WriteLn(R.Name, ': ', Length(Data), ' -> ', Length(Stored), ' bytes, unpacked in ', T1 - T0,
            ' ms, packed in ',
            T2 - T1, ' ms');
        end;
        Z.Sub_004A0844(Again);
        AssertEquals(R.Name + ': file size', Original.Size, Again.Size);
        AssertTrue(R.Name + ': the whole file', CompareByte(Original.Memory^, Again.Memory^, Original.Size) = 0);
      finally
        Again.Free;
        Original.Free;
        Z.Free;
      end;
    until FindNext(R) <> 0;
  finally
    FindClose(R);
  end;
  WriteLn(Count, ' entries, ', Raw, ' bytes, packed ', Packed_);
  AssertTrue('archives in ' + Dir, Count > 0);
end;

{ While a save is loaded, objects that touch each other are pushed apart. Four pushes of one object, input and result
  as the original computed them (a debugger at 0x82C320 while it loaded a save). The depth of the push is the sum of
  the radii plus 1e-5 (0x8F5CC4, not the 1e-40 of OSWGeometry) minus the distance. }
procedure TTestSaves.TestPushOfOverlappingObjects;
const
  Pushes: array[0..3, 0..3] of LongWord = (      { pushing object X Z, result of the pushed object X Z }
    ($42BAD6B2, $42C1E421, $42BB2B36, $42C15959),
    ($42BAD6B2, $42C1E421, $42BB2BEA, $42C15831),
    ($42BB110B, $42C0B995, $42BB2C57, $42C15AB7),
    ($42BB110B, $42C0B995, $42BB2C69, $42C15B20));
var
  A, B: TXGameObject;
  I: Integer;
begin
  A := TXGameObject.Create(nil);
  B := TXGameObject.Create(nil);
  try
    if A.FCollisionInertia = nil then A.FCollisionInertia := TXCollisionInertia.Create(A);
    if B.FCollisionInertia = nil then B.FCollisionInertia := TXCollisionInertia.Create(B);
    TXCollisionInertia(A.FCollisionInertia).F10 := 0.16;
    TXCollisionInertia(B.FCollisionInertia).F10 := 0.16;
    TXCollisionInertia(A.FCollisionInertia).F18 := 0.005;
    PLongWord(@B.FPosition.FCoords[0])^ := $42BB29E1;
    PLongWord(@B.FPosition.FCoords[2])^ := $42C15B89;
    for I := 0 to High(Pushes) do
    begin
      PLongWord(@A.FPosition.FCoords[0])^ := Pushes[I, 0];
      PLongWord(@A.FPosition.FCoords[2])^ := Pushes[I, 1];
      TXCollisionInertia(A.FCollisionInertia).Sub_0082C320(B, True);
      AssertEquals('X after push ' + IntToStr(I), IntToHex(Pushes[I, 2], 8),
        IntToHex(PLongWord(@B.FPosition.FCoords[0])^, 8));
      AssertEquals('Z after push ' + IntToStr(I), IntToHex(Pushes[I, 3], 8),
        IntToHex(PLongWord(@B.FPosition.FCoords[2])^, 8));
    end;
  finally
    B.Free;
    A.Free;
  end;
end;

initialization
  RegisterTest(TTestSaves);
end.

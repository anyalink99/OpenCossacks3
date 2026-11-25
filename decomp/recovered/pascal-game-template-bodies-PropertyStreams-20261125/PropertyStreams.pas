unit PropertyStreams;

interface

uses Classes;

{$A1}

type
  TXBasePropertyView = class
    Reserved4: array[0..3] of Byte;
    Field8: Byte;
    Field9: Byte;
    ReservedA: array[0..1] of Byte;
    procedure InheritedSlot0; virtual; abstract;
    procedure InheritedSlot1; virtual; abstract;
    procedure InheritedSlot2; virtual; abstract;
    procedure InheritedSlot3; virtual; abstract;
    procedure InheritedSlot4; virtual; abstract;
    procedure InheritedSlot5; virtual; abstract;
    procedure WriteToStream(Stream: TStream); virtual;
    procedure ReadFromStream(Stream: TStream); virtual;
  end;

  TXCollisionMeshPropertyView = class(TXBasePropertyView)
    FieldDetection: Byte;
    FieldRayCastIntersect: Byte;
    ReservedE: array[0..1] of Byte;
    FieldPriority: Cardinal;
    Field14: Byte;
    Field15: Byte;
    Field16: Byte;
    Reserved17: array[0..0] of Byte;
    Field18: array[0..23] of Byte;
    Field30: Cardinal;
    Text34: AnsiString;
    Text38: AnsiString;
    FieldUseCustAABBinSP: Byte;
    FieldUseCameraCollision: Byte;
    FieldUseNoSPCull: Byte;
    FieldUseCustTransformed: Byte;
    Field40: Cardinal;
    FieldRayCastUsingTLF: Byte;
    Reserved45: array[0..2] of Byte;
    Text48: AnsiString;
    FieldCIEnabled: Byte;
    FieldCIMovable: Byte;
    Reserved4E: array[0..1] of Byte;
    Field50: Cardinal;
    Field54: Cardinal;
    Field58: Cardinal;
    Field5C: Cardinal;
    Field60: Cardinal;
    Field64: Cardinal;
    Field68: Cardinal;
    Field6C: Cardinal;
    Field70: Cardinal;
    Field74: Cardinal;
    Field78: Cardinal;
    FieldCIMaxCollideCounter: Cardinal;
    Field80: Cardinal;
    FieldBVRayCastIntersect: Byte;
    FieldBVUseTrackNode: Byte;
    FieldBVTestEnabled: Byte;
    Reserved87: array[0..0] of Byte;
    Field88: Cardinal;
    Field8C: Byte;
    Reserved8D: array[0..2] of Byte;
    Field90: Cardinal;
    FieldCollidedExecMMNoneFr: Byte;
    Field95: Byte;
    Reserved96: array[0..1] of Byte;
    Field98: Cardinal;
    FieldCollidedExecMMNoneEn: Byte;
    Field9D: Byte;
    Reserved9E: array[0..1] of Byte;
    FieldA0: Cardinal;
    FieldCollidedExecMMNoneNl: Byte;
    FieldA5: Byte;
    ReservedA6: array[0..1] of Byte;
    FieldA8: Cardinal;
    FieldAC: Byte;
    FieldUnCollidedExecMMNoneFr: Byte;
    FieldAE: Byte;
    ReservedAF: array[0..0] of Byte;
    FieldB0: Cardinal;
    FieldUnCollidedExecMMNoneEn: Byte;
    FieldB5: Byte;
    ReservedB6: array[0..1] of Byte;
    FieldB8: Cardinal;
    FieldUnCollidedExecMMNoneNl: Byte;
    FieldBD: Byte;
    procedure SetText0083B90C(const Value: AnsiString);
    procedure SetText0083B970(const Value: AnsiString);
    procedure WriteToStream(Stream: TStream); override;
    procedure ReadFromStream(Stream: TStream); override;
  end;

  TXDebugPropertyView = class(TXBasePropertyView)
    FieldC: Byte;
    FieldD: Byte;
    procedure WriteToStream(Stream: TStream); override;
    procedure ReadFromStream(Stream: TStream); override;
  end;

  TXFrameAnimationPropertyView = class(TXBasePropertyView)
    TextC: AnsiString;
    Field10: Byte;
    Field11: Byte;
    Field12: Byte;
    Reserved13: array[0..0] of Byte;
    Text14: AnsiString;
    Text18: AnsiString;
    Field1C: Byte;
    Field1D: Byte;
    procedure WriteToStream(Stream: TStream); override;
    procedure ReadFromStream(Stream: TStream); override;
  end;

  TXMainPropertyView = class(TXBasePropertyView)
    TextC: AnsiString;
    Text10: AnsiString;
    Text14: AnsiString;
    Field18: Cardinal;
    Text1C: AnsiString;
    Field20: Cardinal;
    Field24: Byte;
    Field25: Byte;
    Field26: Byte;
    procedure WriteToStream(Stream: TStream); override;
    procedure ReadFromStream(Stream: TStream); override;
  end;

  TXOffsetPropertyView = class(TXBasePropertyView)
    FieldC: array[0..11] of Byte;
    Field18: Byte;
    Field19: Byte;
    Field1A: Byte;
    Field1B: Byte;
    Field1C: Cardinal;
    Field20: Byte;
    Field21: Byte;
    procedure WriteToStream(Stream: TStream); override;
    procedure ReadFromStream(Stream: TStream); override;
  end;

implementation

procedure WriteStreamText(Stream: TStream; Value: AnsiString);
begin
end;

function ReadStreamText(Stream: TStream): AnsiString;
begin
  Result := '';
end;

procedure TXCollisionMeshPropertyView.SetText0083B90C(const Value: AnsiString);
begin
end;

procedure TXCollisionMeshPropertyView.SetText0083B970(const Value: AnsiString);
begin
end;

procedure TXBasePropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Write(Field8, SizeOf(Field8));
    Stream.Write(Field9, SizeOf(Field9));
  end;
end;

procedure TXBasePropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Read(Field8, SizeOf(Field8));
    Stream.Read(Field9, SizeOf(Field9));
  end;
end;

procedure TXMainPropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited WriteToStream(Stream);
    WriteStreamText(Stream, TextC);
    WriteStreamText(Stream, Text10);
    WriteStreamText(Stream, Text14);
    Stream.Write(Field18, SizeOf(Field18));
    WriteStreamText(Stream, Text1C);
    Stream.Write(Field20, SizeOf(Field20));
    Stream.Write(Field24, SizeOf(Field24));
    Stream.Write(Field25, SizeOf(Field25));
    Stream.Write(Field26, SizeOf(Field26));
  end;
end;

procedure TXMainPropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited ReadFromStream(Stream);
    TextC := ReadStreamText(Stream);
    Text10 := ReadStreamText(Stream);
    Text14 := ReadStreamText(Stream);
    Stream.Read(Field18, SizeOf(Field18));
    Text1C := ReadStreamText(Stream);
    Stream.Read(Field20, SizeOf(Field20));
    Stream.Read(Field24, SizeOf(Field24));
    Stream.Read(Field25, SizeOf(Field25));
    Stream.Read(Field26, SizeOf(Field26));
  end;
end;

procedure TXDebugPropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited WriteToStream(Stream);
    Stream.Write(FieldC, SizeOf(FieldC));
    Stream.Write(FieldD, SizeOf(FieldD));
  end;
end;

procedure TXDebugPropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited ReadFromStream(Stream);
    Stream.Read(FieldC, SizeOf(FieldC));
    Stream.Read(FieldD, SizeOf(FieldD));
  end;
end;

procedure TXCollisionMeshPropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited WriteToStream(Stream);
    Stream.Write(FieldDetection, SizeOf(FieldDetection));
    Stream.Write(FieldRayCastIntersect, SizeOf(FieldRayCastIntersect));
    Stream.Write(FieldPriority, SizeOf(FieldPriority));
    WriteStreamText(Stream, Text34);
    WriteStreamText(Stream, Text38);
    Stream.Write(Field14, SizeOf(Field14));
    Stream.Write(Field15, SizeOf(Field15));
    Stream.Write(Field16, SizeOf(Field16));
    Stream.Write(Field18, SizeOf(Field18));
    Stream.Write(Field30, SizeOf(Field30));
    Stream.Write(FieldUseCustAABBinSP, SizeOf(FieldUseCustAABBinSP));
    Stream.Write(FieldUseCameraCollision, SizeOf(FieldUseCameraCollision));
    Stream.Write(FieldUseNoSPCull, SizeOf(FieldUseNoSPCull));
    Stream.Write(FieldUseCustTransformed, SizeOf(FieldUseCustTransformed));
    Stream.Write(Field40, SizeOf(Field40));
    Stream.Write(FieldRayCastUsingTLF, SizeOf(FieldRayCastUsingTLF));
    WriteStreamText(Stream, Text48);
    Stream.Write(FieldCIEnabled, SizeOf(FieldCIEnabled));
    Stream.Write(FieldCIMovable, SizeOf(FieldCIMovable));
    Stream.Write(Field50, SizeOf(Field50));
    Stream.Write(Field54, SizeOf(Field54));
    Stream.Write(Field58, SizeOf(Field58));
    Stream.Write(Field5C, SizeOf(Field5C));
    Stream.Write(Field60, SizeOf(Field60));
    Stream.Write(Field64, SizeOf(Field64));
    Stream.Write(Field68, SizeOf(Field68));
    Stream.Write(Field6C, SizeOf(Field6C));
    Stream.Write(Field70, SizeOf(Field70));
    Stream.Write(Field74, SizeOf(Field74));
    Stream.Write(Field78, SizeOf(Field78));
    Stream.Write(FieldCIMaxCollideCounter, SizeOf(FieldCIMaxCollideCounter));
    Stream.Write(Field80, SizeOf(Field80));
    Stream.Write(FieldBVTestEnabled, SizeOf(FieldBVTestEnabled));
    Stream.Write(Field88, SizeOf(Field88));
    Stream.Write(FieldBVRayCastIntersect, SizeOf(FieldBVRayCastIntersect));
    Stream.Write(FieldBVUseTrackNode, SizeOf(FieldBVUseTrackNode));
    Stream.Write(Field8C, SizeOf(Field8C));
    Stream.Write(Field90, SizeOf(Field90));
    Stream.Write(FieldCollidedExecMMNoneFr, SizeOf(FieldCollidedExecMMNoneFr));
    Stream.Write(Field95, SizeOf(Field95));
    Stream.Write(Field98, SizeOf(Field98));
    Stream.Write(FieldCollidedExecMMNoneEn, SizeOf(FieldCollidedExecMMNoneEn));
    Stream.Write(Field9D, SizeOf(Field9D));
    Stream.Write(FieldA0, SizeOf(FieldA0));
    Stream.Write(FieldCollidedExecMMNoneNl, SizeOf(FieldCollidedExecMMNoneNl));
    Stream.Write(FieldA5, SizeOf(FieldA5));
    Stream.Write(FieldA8, SizeOf(FieldA8));
    Stream.Write(FieldAC, SizeOf(FieldAC));
    Stream.Write(FieldUnCollidedExecMMNoneFr, SizeOf(FieldUnCollidedExecMMNoneFr));
    Stream.Write(FieldAE, SizeOf(FieldAE));
    Stream.Write(FieldB0, SizeOf(FieldB0));
    Stream.Write(FieldUnCollidedExecMMNoneEn, SizeOf(FieldUnCollidedExecMMNoneEn));
    Stream.Write(FieldB5, SizeOf(FieldB5));
    Stream.Write(FieldB8, SizeOf(FieldB8));
    Stream.Write(FieldUnCollidedExecMMNoneNl, SizeOf(FieldUnCollidedExecMMNoneNl));
    Stream.Write(FieldBD, SizeOf(FieldBD));
  end;
end;

procedure TXCollisionMeshPropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited ReadFromStream(Stream);
    Stream.Read(FieldDetection, SizeOf(FieldDetection));
    Stream.Read(FieldRayCastIntersect, SizeOf(FieldRayCastIntersect));
    Stream.Read(FieldPriority, SizeOf(FieldPriority));
    SetText0083B90C(ReadStreamText(Stream));
    SetText0083B970(ReadStreamText(Stream));
    Stream.Read(Field14, SizeOf(Field14));
    Stream.Read(Field15, SizeOf(Field15));
    Stream.Read(Field16, SizeOf(Field16));
    Stream.Read(Field18, SizeOf(Field18));
    Stream.Read(Field30, SizeOf(Field30));
    Stream.Read(FieldUseCustAABBinSP, SizeOf(FieldUseCustAABBinSP));
    Stream.Read(FieldUseCameraCollision, SizeOf(FieldUseCameraCollision));
    Stream.Read(FieldUseNoSPCull, SizeOf(FieldUseNoSPCull));
    Stream.Read(FieldUseCustTransformed, SizeOf(FieldUseCustTransformed));
    Stream.Read(Field40, SizeOf(Field40));
    Stream.Read(FieldRayCastUsingTLF, SizeOf(FieldRayCastUsingTLF));
    Text48 := ReadStreamText(Stream);
    Stream.Read(FieldCIEnabled, SizeOf(FieldCIEnabled));
    Stream.Read(FieldCIMovable, SizeOf(FieldCIMovable));
    Stream.Read(Field50, SizeOf(Field50));
    Stream.Read(Field54, SizeOf(Field54));
    Stream.Read(Field58, SizeOf(Field58));
    Stream.Read(Field5C, SizeOf(Field5C));
    Stream.Read(Field60, SizeOf(Field60));
    Stream.Read(Field64, SizeOf(Field64));
    Stream.Read(Field68, SizeOf(Field68));
    Stream.Read(Field6C, SizeOf(Field6C));
    Stream.Read(Field70, SizeOf(Field70));
    Stream.Read(Field74, SizeOf(Field74));
    Stream.Read(Field78, SizeOf(Field78));
    Stream.Read(FieldCIMaxCollideCounter, SizeOf(FieldCIMaxCollideCounter));
    Stream.Read(Field80, SizeOf(Field80));
    Stream.Read(FieldBVTestEnabled, SizeOf(FieldBVTestEnabled));
    Stream.Read(Field88, SizeOf(Field88));
    Stream.Read(FieldBVRayCastIntersect, SizeOf(FieldBVRayCastIntersect));
    Stream.Read(FieldBVUseTrackNode, SizeOf(FieldBVUseTrackNode));
    Stream.Read(Field8C, SizeOf(Field8C));
    Stream.Read(Field90, SizeOf(Field90));
    Stream.Read(FieldCollidedExecMMNoneFr, SizeOf(FieldCollidedExecMMNoneFr));
    Stream.Read(Field95, SizeOf(Field95));
    Stream.Read(Field98, SizeOf(Field98));
    Stream.Read(FieldCollidedExecMMNoneEn, SizeOf(FieldCollidedExecMMNoneEn));
    Stream.Read(Field9D, SizeOf(Field9D));
    Stream.Read(FieldA0, SizeOf(FieldA0));
    Stream.Read(FieldCollidedExecMMNoneNl, SizeOf(FieldCollidedExecMMNoneNl));
    Stream.Read(FieldA5, SizeOf(FieldA5));
    Stream.Read(FieldA8, SizeOf(FieldA8));
    Stream.Read(FieldAC, SizeOf(FieldAC));
    Stream.Read(FieldUnCollidedExecMMNoneFr, SizeOf(FieldUnCollidedExecMMNoneFr));
    Stream.Read(FieldAE, SizeOf(FieldAE));
    Stream.Read(FieldB0, SizeOf(FieldB0));
    Stream.Read(FieldUnCollidedExecMMNoneEn, SizeOf(FieldUnCollidedExecMMNoneEn));
    Stream.Read(FieldB5, SizeOf(FieldB5));
    Stream.Read(FieldB8, SizeOf(FieldB8));
    Stream.Read(FieldUnCollidedExecMMNoneNl, SizeOf(FieldUnCollidedExecMMNoneNl));
    Stream.Read(FieldBD, SizeOf(FieldBD));
  end;
end;

procedure TXFrameAnimationPropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited WriteToStream(Stream);
    WriteStreamText(Stream, TextC);
    Stream.Write(Field10, SizeOf(Field10));
    Stream.Write(Field11, SizeOf(Field11));
    Stream.Write(Field12, SizeOf(Field12));
    WriteStreamText(Stream, Text14);
    WriteStreamText(Stream, Text18);
    Stream.Write(Field1C, SizeOf(Field1C));
    Stream.Write(Field1D, SizeOf(Field1D));
  end;
end;

procedure TXFrameAnimationPropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited ReadFromStream(Stream);
    TextC := ReadStreamText(Stream);
    Stream.Read(Field10, SizeOf(Field10));
    Stream.Read(Field11, SizeOf(Field11));
    Stream.Read(Field12, SizeOf(Field12));
    Text14 := ReadStreamText(Stream);
    Text18 := ReadStreamText(Stream);
    Stream.Read(Field1C, SizeOf(Field1C));
    Stream.Read(Field1D, SizeOf(Field1D));
  end;
end;

procedure TXOffsetPropertyView.WriteToStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited WriteToStream(Stream);
    Stream.Write(FieldC, SizeOf(FieldC));
    Stream.Write(Field18, SizeOf(Field18));
    Stream.Write(Field19, SizeOf(Field19));
    Stream.Write(Field1B, SizeOf(Field1B));
    Stream.Write(Field1C, SizeOf(Field1C));
    Stream.Write(Field20, SizeOf(Field20));
    Stream.Write(Field21, SizeOf(Field21));
    Stream.Write(Field1A, SizeOf(Field1A));
  end;
end;

procedure TXOffsetPropertyView.ReadFromStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited ReadFromStream(Stream);
    Stream.Read(FieldC, SizeOf(FieldC));
    Stream.Read(Field18, SizeOf(Field18));
    Stream.Read(Field19, SizeOf(Field19));
    Stream.Read(Field1B, SizeOf(Field1B));
    Stream.Read(Field1C, SizeOf(Field1C));
    Stream.Read(Field20, SizeOf(Field20));
    Stream.Read(Field21, SizeOf(Field21));
    Stream.Read(Field1A, SizeOf(Field1A));
  end;
end;

end.

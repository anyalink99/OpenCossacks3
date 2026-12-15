unit XMisc;

interface

uses XCollisionMask, OSWVectorLists, OSWVectorFileObjects, Classes, OSWGeometry, XTrigger, XTypes, OSWGui, OSWTexture, OSWPersistentClasses;

procedure TextureLoadFromStream(Stream: TStream; Texture: TOSWTexture); // @unbound
procedure TextureSaveToStream(Stream: TStream; const FileName: AnsiString; Texture: TOSWTexture); // @unbound
procedure ExtractGroupsFromGameObjectsList(List: TPersistentObjectList); // @unbound
function CalcHash(Data: Pointer; Size: Integer): Integer; // @unbound
function StringReplaceExt(const Source, OldPattern, NewPattern: AnsiString): AnsiString; // @unbound
{$IFDEF LINUX}
function CheckFileAccess(const FileName: AnsiString; Mode: Cardinal): Cardinal; // @unbound
function FileInUse(FileName: AnsiString): Boolean; // @unbound
{$ENDIF}

procedure MakeContourOfCircleList(Circles: TAffineVectorList; var Boundary: TAffineVectorList); // @unbound
procedure MakeContourOfCircleListExt(Circles: TAffineVectorList; var Boundary: TAffineVectorList); // @addr $84757C
function GetArrowStartAngle(const Start, Target: TAffineVector; Speed: Single): Single; // @addr $847314
function GetArrowStartSpeed(const Start, Target: TAffineVector; Angle: Single): Single; // @addr $8474B8

function LoadFixStrStream(Stream: TStream; Count: Integer): AnsiString; // @unbound
procedure SaveFixStrStream(Stream: TStream; Value: AnsiString; Count: Integer); // @unbound
function IsInt32Stream(Stream: TStream; Marker: Integer; Consume: Boolean): Boolean; // @unbound
function TestCollisionPriorityOptionToString(Value: TXCollisionTestPriorityOption): AnsiString; // @unbound
procedure Int32ToTwoInt16(Value: Integer; var Low, High: SmallInt); // @unbound
procedure Int16ToTwoInt8(Value: SmallInt; var Low, High: ShortInt); // @unbound
function VectorAsString(const V: TVector): AnsiString; overload; // @unbound
function VectorAsString(const V: TAffineVector): AnsiString; overload; // @unbound
function StrExists(const Source, SubString: AnsiString): Boolean; // @unbound
function CirclesAroundCircleCount(Radius, OuterRadius: Single): Integer; // @unbound
function LoadStrStreamSafe(Stream: TStream): AnsiString; // @addr $8469D8

function ActorAnimationModeToString(Value: TActorAnimationMode): AnsiString; // @addr $846E1C
function StringToActorAnimationMode(const Value: AnsiString): TActorAnimationMode; // @addr $846E3C

function MovementModeToString(Value: TXMovementMode): AnsiString; // @addr $84707C
function StringToMovementMode(const Value: AnsiString): TXMovementMode; // @addr $84709C

function PickingModeToString(Mode: TXSelectionPickingMode): AnsiString; // @addr $846F3C
function StringToPickingMode(const Value: AnsiString): TXSelectionPickingMode; // @addr $846F5C
function TriggerEventTypeToString(Value: TXTriggerEventType): AnsiString; // @addr $84728C
function StringToTriggerEventType(const Value: AnsiString): TXTriggerEventType; // @addr $8472AC
function TriggerEventModeToString(Value: TXTriggerEventMode): AnsiString; // @addr $8472C4
function StringToTriggerEventMode(const Value: AnsiString): TXTriggerEventMode; // @addr $8472E4
function StringToTestCollisionPriorityOption(const Value: AnsiString): TXCollisionTestPriorityOption; // @addr $8472FC

procedure ParseVendorGLSLProgram(Source: TStrings); overload; // @addr $848270
procedure ParseVendorGLSLProgram(var Source: AnsiString); overload; // @addr $848410 @identity ParseVendorGLSLProgramString
function IsStrANumber(const Text: AnsiString): Boolean; // @addr $848484
function TwoInt32ToInt64(HighPart, LowPart: Integer): Int64; // @addr $8484AC
procedure Int64ToTwoInt32(Value: Int64; var HighPart, LowPart: Integer); // @addr $8484D0
function TwoInt16ToInt32(Low, High: SmallInt): Integer; // @addr $8484E4
function Int32ToInt16(Value, Index: Integer): SmallInt; // @addr $8484F8
function TwoInt8ToInt16(Low, High: ShortInt): SmallInt; // @addr $848508
function Int16ToInt8(Value: SmallInt; Index: Integer): ShortInt; // @addr $84851C

function ExtFromFileName(const FileName: AnsiString): AnsiString; // @addr $8467EC
function ExtractFileName(const FileName: AnsiString): AnsiString; // @addr $846810
function OptimizeFilePath(const BaseName, FileName: AnsiString): AnsiString; // @addr $846868
function ApplicationRelFilePath(const FileName: AnsiString): AnsiString; // @addr $846924
function FileCreateValid(const FileName: AnsiString): Boolean; // @addr $8469A4
procedure SeekStrStream(Stream: TStream); // @addr $8469A8
function LoadStrStream(Stream: TStream): AnsiString; // @addr $846A44
procedure SaveStrStream(Stream: TStream; Value: AnsiString); // @addr $846A88
function LoadWStrStream(Stream: TStream): WideString; // @addr $846AFC
procedure SaveWStrStream(Stream: TStream; Value: WideString); // @unbound
function WrapString(const Text: AnsiString; Width: Integer): AnsiString; // @unbound
function WrapWideString(const Text: WideString; Width: Integer): WideString; // @unbound
function IsStrStream(Stream: TStream; Marker: AnsiString; Consume: Boolean): Boolean; // @addr $846B40
function LoadInt32Stream(Stream: TStream): Integer; // @addr $846C08
procedure SaveInt32Stream(Stream: TStream; Value: Integer); // @addr $846C28
function SeekToEndOfStrStream(Stream: TStream; Marker: AnsiString): Boolean; // @addr $846C40
function ControlModeToString(Value: TXControlMode): AnsiString; // @addr $846DC4
function StringToControlMode(const Value: AnsiString): TXControlMode; // @addr $846DE4
function AnimationCyclesModeToString(Value: TXAnimationCyclesMode): AnsiString; // @addr $846E74
function StringToAnimationCyclesMode(const Value: AnsiString): TXAnimationCyclesMode; // @addr $846E94
function VAlignToString(Value: TOSWVAlign): AnsiString; // @addr $846ECC
function StringToVAlign(const Value: AnsiString): TOSWVAlign; // @addr $846EEC
function HAlignToString(Value: TOSWHAlign): AnsiString; // @addr $846F04
function StringToHAlign(const Value: AnsiString): TOSWHAlign; // @addr $846F24
function CollisionBoundingModeToString(Value: TXCollisionBoundingMode): AnsiString; // @addr $846F74
function StringToCollisionBoundingMode(const Value: AnsiString): TXCollisionBoundingMode; // @addr $846F94
function CollisionBoundingDataToString(Value: TXCollisionBoundingData): AnsiString; // @addr $846FCC
function StringToCollisionBoundingData(const Value: AnsiString): TXCollisionBoundingData; // @addr $846FEC
function CollisionBoundingSpaceToString(Value: TXCollisionBoundingSpace): AnsiString; // @addr $847024
function StringToCollisionBoundingSpace(const Value: AnsiString): TXCollisionBoundingSpace; // @addr $847044
function StringToObservationRotatingMode(const Value: AnsiString): TXObservationRotatingMode; // @addr $8470D4
function StringToGridFormat(const Value: AnsiString): TXGridFormat; // @addr $84710C
function GridFormatToString(Value: TXGridFormat): AnsiString; // @addr $847144
function RelativePositionToString(Value: TXRelativePosition): AnsiString; // @addr $847164
function RelativeQuarterToString(Value: TXRelativeQuarter): AnsiString; // @addr $847184
function StringToRelativeQuarter(const Value: AnsiString): TXRelativeQuarter; // @addr $8471A4
function CameraControlModeToString(Value: TXCameraControlMode): AnsiString; // @addr $8471DC
function StringToCameraControlMode(const Value: AnsiString): TXCameraControlMode; // @addr $8471FC
function OffsetCollideOptionToString(Value: TXOffsetCollideOption): AnsiString; // @addr $847234
function StringToOffsetCollideOption(const Value: AnsiString): TXOffsetCollideOption; // @addr $847254

implementation

uses OSWMisc, OSWSerializer, XMath, OSWOpenGL, SysUtils, Forms, Math, XWideStrUtils, XGameObject, XGroup{$IFDEF LINUX}, LazFileUtils{$ENDIF};

type
  TInt64Parts = array[0..1] of Integer;
  TIntegerWords = array[0..1] of SmallInt;
  TSmallIntBytes = array[0..1] of ShortInt;

var
  ArrowGravity: Single = 9.8; // @addr $8FA7E8


{ @routine $8467EC ExtFromFileName }
function ExtFromFileName(const FileName: AnsiString): AnsiString;
begin
  Result := ExtractFileExt(FileName);
  Delete(Result, 1, 1);
end;
{ @end $8467EC }

{ @routine $846810 ExtractFileName }
function ExtractFileName(const FileName: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := SysUtils.ExtractFileName(FileName);
  for I := Length(Result) downto 1 do
  begin
    if Result[I] in ['/', ':', '\'] then Break;
    if Result[I] = '.' then
    begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
  end;
end;
{ @end $846810 }

{ @routine $846868 OptimizeFilePath }
function OptimizeFilePath(const BaseName, FileName: AnsiString): AnsiString;
var
  BasePath: AnsiString;
begin
  Result := FileName;
  BasePath := ExtractFilePath(BaseName);
  if Pos(BasePath, Result) = 1 then
    Delete(Result, 1, Length(BasePath));
  {$IFNDEF LINUX}
  if (Pos('.\', Result) <> 1) and (Pos(':\', Result) = 0) then
    Result := '.\' + Result;
  {$ENDIF}
end;
{ @end $846868 }

{ @routine $846924 ApplicationRelFilePath }
function ApplicationRelFilePath(const FileName: AnsiString): AnsiString;
begin
  if IsConsole then Result := OptimizeFilePath(ParamStr(0), FileName)
  else Result := OptimizeFilePath(Application.ExeName, FileName);
end;
{ @end $846924 }

{ @routine $8469A4 FileCreateValid }
function FileCreateValid(const FileName: AnsiString): Boolean;
begin
  Result := True;
end;
{ @end $8469A4 }

{ @routine $8469A8 SeekStrStream }
procedure SeekStrStream(Stream: TStream);
var
  Length: Integer;
begin
  if Stream <> nil then
    if Stream.Read(Length, SizeOf(Length)) = SizeOf(Length) then
      Stream.Seek(Int64(Length), soCurrent);
end;
{ @end $8469A8 }

{ @routine $8469D8 LoadStrStreamSafe }
function LoadStrStreamSafe(Stream: TStream): AnsiString;
var
  Count: Integer;
begin
  Result := '';
  if (Stream <> nil) and (Stream.Read(Count, SizeOf(Count)) = SizeOf(Count)) then
  begin
    Count := MinInt64(Count, Stream.Size - Stream.Position);
    SetLength(Result, Count);
    Stream.Read(Pointer(Result)^, Count);
  end;
end;
{ @end $8469D8 }

{ @routine $846A44 LoadStrStream }
function LoadStrStream(Stream: TStream): AnsiString;
var
  Count: Integer;
begin
  Result := '';
  if (Stream <> nil) and (Stream.Read(Count, SizeOf(Count)) = SizeOf(Count)) then
  begin
    SetLength(Result, Count);
    Stream.Read(Pointer(Result)^, Count);
  end;
end;
{ @end $846A44 }

{ @routine $846A88 SaveStrStream }
procedure SaveStrStream(Stream: TStream; Value: AnsiString);
var
  Count: Integer;
begin
  if Stream <> nil then
  begin
    Count := Length(Value);
    Stream.Write(Count, SizeOf(Count));
    Stream.Write(Pointer(Value)^, Count);
  end;
end;
{ @end $846A88 }

function LoadFixStrStream(Stream: TStream; Count: Integer): AnsiString;
begin
  Result := '';
  if Stream <> nil then
  begin
    SetLength(Result, Count);
    Stream.Read(Pointer(Result)^, Count);
  end;
end;

procedure SaveFixStrStream(Stream: TStream; Value: AnsiString; Count: Integer);
begin
  if Stream <> nil then Stream.Write(Pointer(Value)^, Count);
end;

{ @routine $846AFC LoadWStrStream }
function LoadWStrStream(Stream: TStream): WideString;
var
  Count: Integer;
begin
  Result := '';
  if Assigned(Stream) and (Stream.Read(Count, SizeOf(Count)) = SizeOf(Count)) then
  begin
    SetLength(Result, Count);
    Stream.Read(Pointer(Result)^, Count * SizeOf(WideChar));
  end;
end;
{ @end $846AFC }

procedure SaveWStrStream(Stream: TStream; Value: WideString);
var
  Count: Integer;
begin
  if Assigned(Stream) then
  begin
    Count := Length(Value);
    Stream.Write(Count, SizeOf(Count));
    Stream.Write(Pointer(Value)^, Count * SizeOf(WideChar));
  end;
end;

{ @routine $846B40 IsStrStream }
function IsStrStream(Stream: TStream; Marker: AnsiString; Consume: Boolean): Boolean;
var
  Position, MarkerLength: Integer;
  Value: AnsiString;
begin
  Result := False;
  Position := Stream.Position;
  MarkerLength := 0;
  Stream.Read(MarkerLength, SizeOf(MarkerLength));
  if Length(Marker) = MarkerLength then
  begin
    SetLength(Value, MarkerLength);
    Stream.Read(Value[1], MarkerLength);
    Result := SameText(Value, Marker);
  end;
  if not (Result and Consume) then
    Stream.Position := Position;
end;
{ @end $846B40 }

{ @routine $846C08 LoadInt32Stream }
function LoadInt32Stream(Stream: TStream): Integer;
begin
  if Stream <> nil then Stream.Read(Result, SizeOf(Result))
  else Result := 0;
end;
{ @end $846C08 }

{ @routine $846C28 SaveInt32Stream }
procedure SaveInt32Stream(Stream: TStream; Value: Integer);
begin
  if Stream <> nil then Stream.Write(Value, SizeOf(Value));
end;
{ @end $846C28 }

function IsInt32Stream(Stream: TStream; Marker: Integer; Consume: Boolean): Boolean;
var
  Value, Position: Integer;
begin
  Result := False;
  Position := Stream.Position;
  Value := Marker + 1;
  Stream.Read(Value, SizeOf(Value));
  if not (Consume and (Value = Marker)) then Stream.Position := Position;
end;

{ @routine $846C40 SeekToEndOfStrStream }
function SeekToEndOfStrStream(Stream: TStream; Marker: AnsiString): Boolean;
var
  MarkerLength, Count, Position, ReadCount: Integer;
  Value: AnsiString;
begin
  Result := False;
  MarkerLength := Length(Marker);
  if Stream <> nil then
    while Stream.Position < Stream.Size do
    begin
      Stream.Read(Count, SizeOf(Count));
      if Count = MarkerLength then
      begin
        Position := Stream.Position;
        ReadCount := Math.Min(Int64(MarkerLength), Stream.Size - Stream.Position);
        SetLength(Value, ReadCount);
        Stream.Read(Pointer(Value)^, ReadCount);
        if LowerCase(Marker) = LowerCase(Value) then
        begin
          Result := True;
          Break;
        end;
        Stream.Position := Position - SizeOf(Count) + 1;
      end
      else if Stream.Position < Stream.Size then
        Stream.Position := Stream.Position - SizeOf(Count) + 1;
    end;
end;
{ @end $846C40 }

{ @routine $846DC4 ControlModeToString }
function ControlModeToString(Value: TXControlMode): AnsiString;
begin
  Result := cControlMode[Value];
end;
{ @end $846DC4 }

{ @routine $846DE4 StringToControlMode }
function StringToControlMode(const Value: AnsiString): TXControlMode;
var
  Index: TXControlMode;
begin
  Result := cmNone;
  for Index := Low(cControlMode) to High(cControlMode) do
    if SameText(Value, cControlMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $846DE4 }

{ @routine $846E1C ActorAnimationModeToString }
function ActorAnimationModeToString(Value: TActorAnimationMode): AnsiString;
begin
  Result := cActorAnimationMode[Value];
end;
{ @end $846E1C }

{ @routine $846E3C StringToActorAnimationMode }
function StringToActorAnimationMode(const Value: AnsiString): TActorAnimationMode;
var
  Index: TActorAnimationMode;
begin
  Result := aamNone;
  for Index := Low(cActorAnimationMode) to High(cActorAnimationMode) do
    if SameText(Value, cActorAnimationMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $846E3C }

{ @routine $846E74 AnimationCyclesModeToString }
function AnimationCyclesModeToString(Value: TXAnimationCyclesMode): AnsiString;
begin
  Result := cAnimationCyclesMode[Value];
end;
{ @end $846E74 }

{ @routine $846E94 StringToAnimationCyclesMode }
function StringToAnimationCyclesMode(const Value: AnsiString): TXAnimationCyclesMode;
var
  Index: TXAnimationCyclesMode;
begin
  Result := acmNone;
  for Index := Low(cAnimationCyclesMode) to High(cAnimationCyclesMode) do
    if SameText(Value, cAnimationCyclesMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $846E94 }

{ @routine $846ECC VAlignToString }
function VAlignToString(Value: TOSWVAlign): AnsiString;
begin
  Result := cTOSWVAlign[Value];
end;
{ @end $846ECC }

{ @routine $846EEC StringToVAlign }
function StringToVAlign(const Value: AnsiString): TOSWVAlign;
begin
  Result := TOSWVAlign(GetEnumByName(cTOSWVAlign, Value, 0));
end;
{ @end $846EEC }

{ @routine $846F04 HAlignToString }
function HAlignToString(Value: TOSWHAlign): AnsiString;
begin
  Result := cTOSWHAlign[Value];
end;
{ @end $846F04 }

{ @routine $846F24 StringToHAlign }
function StringToHAlign(const Value: AnsiString): TOSWHAlign;
begin
  Result := TOSWHAlign(GetEnumByName(cTOSWHAlign, Value, 0));
end;
{ @end $846F24 }

{ @routine $846F3C PickingModeToString }
function PickingModeToString(Mode: TXSelectionPickingMode): AnsiString;
begin
  Result := cTXSelectionPickingMode[Mode];
end;
{ @end $846F3C }

{ @routine $846F5C StringToPickingMode }
function StringToPickingMode(const Value: AnsiString): TXSelectionPickingMode;
begin
  Result := TXSelectionPickingMode(GetEnumByName(cTXSelectionPickingMode, Value, Ord(spmClear)));
end;
{ @end $846F5C }

{ @routine $846F74 CollisionBoundingModeToString }
function CollisionBoundingModeToString(Value: TXCollisionBoundingMode): AnsiString;
begin
  Result := cCollisionBoundingMode[Value];
end;
{ @end $846F74 }

{ @routine $846F94 StringToCollisionBoundingMode }
function StringToCollisionBoundingMode(const Value: AnsiString): TXCollisionBoundingMode;
var
  Index: TXCollisionBoundingMode;
begin
  Result := cbmAABB;
  for Index := Low(cCollisionBoundingMode) to High(cCollisionBoundingMode) do
    if SameText(Value, cCollisionBoundingMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $846F94 }

{ @routine $846FCC CollisionBoundingDataToString }
function CollisionBoundingDataToString(Value: TXCollisionBoundingData): AnsiString;
begin
  Result := cCollisionBoundingData[Value];
end;
{ @end $846FCC }

{ @routine $846FEC StringToCollisionBoundingData }
function StringToCollisionBoundingData(const Value: AnsiString): TXCollisionBoundingData;
var
  Index: TXCollisionBoundingData;
begin
  Result := cbdGeometry;
  for Index := Low(cCollisionBoundingData) to High(cCollisionBoundingData) do
    if SameText(Value, cCollisionBoundingData[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $846FEC }

{ @routine $847024 CollisionBoundingSpaceToString }
function CollisionBoundingSpaceToString(Value: TXCollisionBoundingSpace): AnsiString;
begin
  Result := cCollisionBoundingSpace[Value];
end;
{ @end $847024 }

{ @routine $847044 StringToCollisionBoundingSpace }
function StringToCollisionBoundingSpace(const Value: AnsiString): TXCollisionBoundingSpace;
var
  Index: TXCollisionBoundingSpace;
begin
  Result := cbsProj;
  for Index := Low(cCollisionBoundingSpace) to High(cCollisionBoundingSpace) do
    if SameText(Value, cCollisionBoundingSpace[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $847044 }

{ @routine $84707C MovementModeToString }
function MovementModeToString(Value: TXMovementMode): AnsiString;
begin
  Result := cMovementMode[Value];
end;
{ @end $84707C }

{ @routine $84709C StringToMovementMode }
function StringToMovementMode(const Value: AnsiString): TXMovementMode;
var
  Index: TXMovementMode;
begin
  Result := mmNone;
  for Index := Low(cMovementMode) to High(cMovementMode) do
    if SameText(Value, cMovementMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $84709C }

{ @routine $8470D4 StringToObservationRotatingMode }
function StringToObservationRotatingMode(const Value: AnsiString): TXObservationRotatingMode;
var
  Index: TXObservationRotatingMode;
begin
  Result := trmNone;
  for Index := Low(cObservationRotatingMode) to High(cObservationRotatingMode) do
    if SameText(Value, cObservationRotatingMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $8470D4 }

{ @routine $84710C StringToGridFormat }
function StringToGridFormat(const Value: AnsiString): TXGridFormat;
var
  Index: TXGridFormat;
begin
  Result := gfNone;
  for Index := Low(cGridFormat) to High(cGridFormat) do
    if SameText(Value, cGridFormat[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $84710C }

{ @routine $847144 GridFormatToString }
function GridFormatToString(Value: TXGridFormat): AnsiString;
begin
  Result := cGridFormat[Value];
end;
{ @end $847144 }

{ @routine $847164 RelativePositionToString }
function RelativePositionToString(Value: TXRelativePosition): AnsiString;
begin
  Result := cRelativePosition[Value];
end;
{ @end $847164 }

{ @routine $847184 RelativeQuarterToString }
function RelativeQuarterToString(Value: TXRelativeQuarter): AnsiString;
begin
  Result := cRelativeQuarter[Value];
end;
{ @end $847184 }

{ @routine $8471A4 StringToRelativeQuarter }
function StringToRelativeQuarter(const Value: AnsiString): TXRelativeQuarter;
var
  Index: TXRelativeQuarter;
begin
  Result := rqBack;
  for Index := Low(cRelativeQuarter) to High(cRelativeQuarter) do
    if SameText(Value, cRelativeQuarter[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $8471A4 }

{ @routine $8471DC CameraControlModeToString }
function CameraControlModeToString(Value: TXCameraControlMode): AnsiString;
begin
  Result := cCameraControlMode[Value];
end;
{ @end $8471DC }

{ @routine $8471FC StringToCameraControlMode }
function StringToCameraControlMode(const Value: AnsiString): TXCameraControlMode;
var
  Index: TXCameraControlMode;
begin
  Result := ccmNone;
  for Index := Low(cCameraControlMode) to High(cCameraControlMode) do
    if SameText(Value, cCameraControlMode[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $8471FC }

{ @routine $847234 OffsetCollideOptionToString }
function OffsetCollideOptionToString(Value: TXOffsetCollideOption): AnsiString;
begin
  Result := cOffsetCollideOption[Value];
end;
{ @end $847234 }

{ @routine $847254 StringToOffsetCollideOption }
function StringToOffsetCollideOption(const Value: AnsiString): TXOffsetCollideOption;
var
  Index: TXOffsetCollideOption;
begin
  Result := ocoTerrain;
  for Index := Low(cOffsetCollideOption) to High(cOffsetCollideOption) do
    if SameText(Value, cOffsetCollideOption[Index]) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $847254 }

{ @routine $84728C TriggerEventTypeToString }
function TriggerEventTypeToString(Value: TXTriggerEventType): AnsiString;
begin
  Result := cTXTriggerEventType[Value];
end;
{ @end $84728C }

{ @routine $8472AC StringToTriggerEventType }
function StringToTriggerEventType(const Value: AnsiString): TXTriggerEventType;
begin
  Result := TXTriggerEventType(GetEnumByName(cTXTriggerEventType, Value, 0));
end;
{ @end $8472AC }

{ @routine $8472C4 TriggerEventModeToString }
function TriggerEventModeToString(Value: TXTriggerEventMode): AnsiString;
begin
  Result := cTXTriggerEventMode[Value];
end;
{ @end $8472C4 }

{ @routine $8472E4 StringToTriggerEventMode }
function StringToTriggerEventMode(const Value: AnsiString): TXTriggerEventMode;
begin
  Result := TXTriggerEventMode(GetEnumByName(cTXTriggerEventMode, Value, 0));
end;
{ @end $8472E4 }

function TestCollisionPriorityOptionToString(Value: TXCollisionTestPriorityOption): AnsiString;
begin
  Result := cTXCollisionTestPriorityOption[Value];
end;

{ @routine $8472FC StringToTestCollisionPriorityOption }
function StringToTestCollisionPriorityOption(const Value: AnsiString): TXCollisionTestPriorityOption;
begin
  Result := TXCollisionTestPriorityOption(GetEnumByName(cTXCollisionTestPriorityOption, Value, 0));
end;
{ @end $8472FC }

{ @routine $847314 GetArrowStartAngle }
function GetArrowStartAngle(const Start, Target: TAffineVector; Speed: Single): Single;
var
  Delta: TAffineVector;
  Distance, HalfSpeed, Rise, Drop, Discriminant: Single;
begin
  Delta := VectorSubtract(Start, Target);
  Delta[1] := 0;
  Distance := VectorLength(Delta);
  if Distance <> 0 then
  begin
    HalfSpeed := Speed / 2;
    Rise := (Target[1] - Start[1]) * Speed / 2 / Distance;
    Drop := (Target[1] - Start[1]) * Speed / 2 / Distance + G * Distance / 2 / Speed;
    Discriminant := Rise * Rise * Drop * Drop -
      (HalfSpeed * HalfSpeed + Rise * Rise) * (Drop * Drop - HalfSpeed * HalfSpeed);
    if Discriminant > 0 then
    begin
      Result := OSWGeometry.RadToDeg(OSWGeometry.ArcCos(ClampValue((-Rise * Drop + Sqrt(Discriminant)) /
        (HalfSpeed * HalfSpeed + Rise * Rise), -1, 1)) / 2);
      if Abs(Sin(OSWGeometry.DegToRad(Result) * 2) * HalfSpeed - (Cos(OSWGeometry.DegToRad(Result) * 2) * Rise + Drop)) > 0.01 then
        Result := -Result;
    end
    else Result := 45;
  end
  else Result := 90;
end;
{ @end $847314 }

{ @routine $8474B8 GetArrowStartSpeed }
function GetArrowStartSpeed(const Start, Target: TAffineVector; Angle: Single): Single;
var
  Distance, Height, Radians: Single;
begin
  Distance := VectorDistance2D(Start, Target);
  Height := Target[1] - Start[1];
  Radians := Angle / 180 * Pi;
  Result := ArrowGravity * Distance * Distance /
    ((OSWGeometry.Tan(Radians) * Distance - Height) * 2 * Cos(Radians) * Cos(Radians));
  if Result > 0 then Result := Sqrt(Result)
  else Result := 50;
end;
{ @end $8474B8 }

function VectorAsString(const V: TVector): AnsiString;
begin
  Result := Format('(%.3f; %.3f; %.3f; %.3f)', [V[0], V[1], V[2], V[3]]);
end;

function VectorAsString(const V: TAffineVector): AnsiString;
begin
  Result := Format('(%.3f; %.3f; %.3f)', [V[0], V[1], V[2]]);
end;

procedure TextureLoadFromStream(Stream: TStream; Texture: TOSWTexture);
var
  Compression: TOSWTextureCompression;
  FilteringQuality: TOSWTextureFilteringQuality;
  ImageAlpha: TOSWTextureImageAlpha;
  MagFilter: TGLMagFilter;
  MappingMode: TOSWTextureMappingMode;
  MinFilter: TGLMinFilter;
  TextureFormat: TOSWTextureFormat;
  TextureMode: TOSWTextureMode;
  TextureWrap: TOSWTextureWrap;
  Disabled: Boolean;
  Coordinate: Single;
begin
  if Assigned(Stream) and Assigned(Texture) then
    with Stream do
    begin
      Read(Compression, SizeOf(Compression));
      Texture.Compression := Compression;
      Read(Disabled, SizeOf(Disabled));
      Texture.Disabled := Disabled;
      Read(FilteringQuality, SizeOf(FilteringQuality));
      Texture.FilteringQuality := FilteringQuality;
      Read(ImageAlpha, SizeOf(ImageAlpha));
      Texture.ImageAlpha := ImageAlpha;
      Read(MagFilter, SizeOf(MagFilter));
      Texture.MagFilter := MagFilter;
      Read(MappingMode, SizeOf(MappingMode));
      Texture.MappingMode := MappingMode;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingSCoordinates.X := Coordinate;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingSCoordinates.Y := Coordinate;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingSCoordinates.Z := Coordinate;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingTCoordinates.X := Coordinate;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingTCoordinates.Y := Coordinate;
      Read(Coordinate, SizeOf(Coordinate));
      Texture.MappingTCoordinates.Z := Coordinate;
      Read(MinFilter, SizeOf(MinFilter));
      Texture.MinFilter := MinFilter;
      Read(TextureFormat, SizeOf(TextureFormat));
      Texture.TextureFormat := TextureFormat;
      Read(TextureMode, SizeOf(TextureMode));
      Texture.TextureMode := TextureMode;
      Read(TextureWrap, SizeOf(TextureWrap));
      Texture.TextureWrap := TextureWrap;
    end;
end;

procedure TextureSaveToStream(Stream: TStream; const FileName: AnsiString; Texture: TOSWTexture);
var
  Compression: TOSWTextureCompression;
  FilteringQuality: TOSWTextureFilteringQuality;
  ImageAlpha: TOSWTextureImageAlpha;
  MagFilter: TGLMagFilter;
  MappingMode: TOSWTextureMappingMode;
  MinFilter: TGLMinFilter;
  TextureFormat: TOSWTextureFormat;
  TextureMode: TOSWTextureMode;
  TextureWrap: TOSWTextureWrap;
  Disabled: Boolean;
  Coordinate: Single;
begin
  if Assigned(Stream) and Assigned(Texture) then
    with Stream do
    begin
      Compression := Texture.Compression;
      Write(Compression, SizeOf(Compression));
      Disabled := Texture.Disabled;
      Write(Disabled, SizeOf(Disabled));
      FilteringQuality := Texture.FilteringQuality;
      Write(FilteringQuality, SizeOf(FilteringQuality));
      ImageAlpha := Texture.ImageAlpha;
      Write(ImageAlpha, SizeOf(ImageAlpha));
      MagFilter := Texture.MagFilter;
      Write(MagFilter, SizeOf(MagFilter));
      MappingMode := Texture.MappingMode;
      Write(MappingMode, SizeOf(MappingMode));
      Coordinate := Texture.MappingSCoordinates.X;
      Write(Coordinate, SizeOf(Coordinate));
      Coordinate := Texture.MappingSCoordinates.Y;
      Write(Coordinate, SizeOf(Coordinate));
      Coordinate := Texture.MappingSCoordinates.Z;
      Write(Coordinate, SizeOf(Coordinate));
      Coordinate := Texture.MappingTCoordinates.X;
      Write(Coordinate, SizeOf(Coordinate));
      Coordinate := Texture.MappingTCoordinates.Y;
      Write(Coordinate, SizeOf(Coordinate));
      Coordinate := Texture.MappingTCoordinates.Z;
      Write(Coordinate, SizeOf(Coordinate));
      MinFilter := Texture.MinFilter;
      Write(MinFilter, SizeOf(MinFilter));
      TextureFormat := Texture.TextureFormat;
      Write(TextureFormat, SizeOf(TextureFormat));
      TextureMode := Texture.TextureMode;
      Write(TextureMode, SizeOf(TextureMode));
      TextureWrap := Texture.TextureWrap;
      Write(TextureWrap, SizeOf(TextureWrap));
    end;
end;

procedure ExtractGroupsFromGameObjectsList(List: TPersistentObjectList);
var
  I: Integer;
  Group: TXGroup;
  GameObject: TXGameObject;
begin
  for I := List.Count - 1 downto 0 do
    if List[I] is TXGameObject then
    begin
      GameObject := TXGameObject(List[I]);
      Group := TXGroup(GameObject.FGroup);
      if (Group <> nil) and (List.IndexOf(Group) = -1) then List.Add(Group);
    end;
end;

procedure MakeContourOfCircleList(Circles: TAffineVectorList; var Boundary: TAffineVectorList);
var
  Distance, Angle, StartAngle, BestAngle, Delta: Single;
  Point, ExistingPoint, CircleIndices, StartPoint, CurrentPoint, FirstHit,
    SecondHit, NextPoint, StartIndices: TAffineVector;
  I, J, K, CircleIndex, First, Last, Position, NextIndex: Integer;
  Outside: Boolean;

  function Dist(A, B: TAffineVector): Single;
  begin
    Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]));
  end;

  function PointOutsideAllCircles(P: TAffineVector; List: TAffineVectorList;
    Skip: Integer): Boolean;
  var
    N: Integer;
  begin
    Result := True;
    for N := 0 to List.Count - 1 do
      if (Dist(P, List[N]) < List[N][2]) and (N <> Skip) then
      begin
        Result := False;
        Break;
      end;
  end;

begin
  First := 0;
  Boundary.Clear;
  // Each exposed arc is returned as two endpoints followed by its circle.
  for I := 0 to Circles.Count - 1 do
  begin
    Outside := True;
    for J := 0 to Circles.Count - 1 do
      if I <> J then
        if Circles[I][2] + Circles[J][2] > Dist(Circles[I], Circles[J]) then
        begin
          if Abs(Circles[I][2] - Circles[J][2]) < Dist(Circles[I], Circles[J]) then
          begin
            Outside := False;
            Break;
          end;
          if Circles[J][2] > Circles[I][2] then
          begin
            Outside := False;
            Break;
          end;
        end;
    if Outside then
    begin
      Point := Circles[I];
      Point[0] := Point[0] - Point[2];
      Boundary.Add(Point);
      Point[0] := Point[0] + 2 * Point[2];
      Boundary.Add(Point);
      Point := Circles[I];
      Boundary.Add(Point);
      Point := Circles[I];
      Point[0] := Point[0] + Point[2];
      Boundary.Add(Point);
      Point[0] := Point[0] - 2 * Point[2];
      Boundary.Add(Point);
      Point := Circles[I];
      Boundary.Add(Point);
      Inc(First, 6);
    end;
  end;

  // After the isolated circles, keep pairs of intersections and their circle indices.
  Last := First - 1;
  for I := 0 to Circles.Count - 1 do
  begin
    for J := Last downto First do
      if (J - First) mod 2 = 0 then
      begin
        ExistingPoint := Boundary[J];
        if Dist(ExistingPoint, Circles[I]) < Circles[I][2] then
        begin
          Dec(Last, 2);
          Boundary.Delete(J + 1);
          Boundary.Delete(J);
        end;
      end;
    for J := 0 to I - 1 do
    begin
      Distance := Dist(Circles[I], Circles[J]);
      if (Distance < Circles[I][2] + Circles[J][2]) and
         (Distance > Abs(Circles[I][2] - Circles[J][2])) then
      begin
        CirclesIntersection(Circles[I][0], Circles[I][1], Circles[I][2],
          Circles[J][0], Circles[J][1], Circles[J][2],
          FirstHit[0], FirstHit[1], SecondHit[0], SecondHit[1]);
        FirstHit[2] := 0;
        SecondHit[2] := 0;
        Outside := True;
        for K := 0 to I - 1 do
          if (K <> J) and (Dist(FirstHit, Circles[K]) < Circles[K][2]) then
          begin
            Outside := False;
            Break;
          end;
        if Outside then
        begin
          Boundary.Add(FirstHit);
          CircleIndices[0] := I;
          CircleIndices[1] := J;
          Boundary.Add(CircleIndices);
          Inc(Last, 2);
        end;
        Outside := True;
        for K := 0 to I - 1 do
          if (K <> J) and (Dist(SecondHit, Circles[K]) < Circles[K][2]) then
          begin
            Outside := False;
            Break;
          end;
        if Outside then
        begin
          Boundary.Add(SecondHit);
          CircleIndices[0] := I;
          CircleIndices[1] := J;
          Boundary.Add(CircleIndices);
          Inc(Last, 2);
        end;
      end;
    end;
  end;

  if Last >= First then
  begin
    Position := First;
    while Position < Last do
    begin
      StartPoint := Boundary[Position];
      StartIndices := Boundary[Position + 1];
      K := 0;
      while K < 2 do
      begin
        CircleIndex := OSWGeometry.Round(Boundary[Position + 1][K]);
        Point := VectorSubtract(StartPoint, Circles[CircleIndex]);
        Point[2] := 0;
        NormalizeVector(Point);
        StartAngle := AngleBySinCos(Point[0], Point[1]);
        StartAngle := OSWGeometry.RadToDeg(StartAngle);
        BestAngle := 3.4e38;
        for I := First + 2 to Last do
          if ((I - First) mod 2 = 0) and (I + 1 <= Last) then
            if (Boundary[I + 1][0] = CircleIndex) or (Boundary[I + 1][1] = CircleIndex) then
            begin
              Point := Boundary[I];
              FirstHit := VectorSubtract(Point, Circles[CircleIndex]);
              FirstHit[2] := 0;
              NormalizeVector(FirstHit);
              Angle := AngleBySinCos(FirstHit[0], FirstHit[1]);
              Angle := OSWGeometry.RadToDeg(Angle);
              Delta := Angle - StartAngle;
              if Delta < 0 then Delta := Delta + 360;
              if Delta < BestAngle then
              begin
                BestAngle := Delta;
                CurrentPoint := Point;
                NextIndex := I;
              end;
            end;
        FirstHit := VectorSubtract(CurrentPoint, Circles[CircleIndex]);
        FirstHit[2] := 0;
        NormalizeVector(FirstHit);
        Angle := AngleBySinCos(FirstHit[0], FirstHit[1]);
        Angle := OSWGeometry.RadToDeg(Angle);
        Angle := (Angle - StartAngle) * 0.5;
        Angle := OSWGeometry.DegToRad(Angle);
        Point := AffineVectorMake(Sin(Angle), Cos(Angle), 0);
        ScaleVector(Point, Circles[CircleIndex][2]);
        Point[2] := 0;
        NormalizeVector(Point);
        ScaleVector(Point, Circles[CircleIndex][2]);
        Point := VectorAdd(Point, Circles[CircleIndex]);
        Point[2] := 0;
        if VectorCrossProduct(VectorSubtract(StartPoint, Point),
          VectorSubtract(CurrentPoint, StartPoint))[2] > 0 then
          Point := VectorAdd(VectorNegate(VectorSubtract(Point, Circles[CircleIndex])), Circles[CircleIndex]);
        if PointOutsideAllCircles(Point, Circles, CircleIndex) then
        begin
          Boundary[Position + 1] := AffineVectorMake(Boundary[Position + 1][0],
            Boundary[Position + 1][1], CircleIndex);
          Break;
        end;
        Inc(K);
      end;

      Inc(Position, 2);
      for I := First to Last do
        if ((I - First) mod 2 = 0) and (Dist(Boundary[I], CurrentPoint) < 0.000001) then
        begin
          Boundary.Exchange(I, Position);
          Boundary.Exchange(I + 1, Position + 1);
          Boundary[I + 1] := AffineVectorMake(Boundary[I + 1][0], Boundary[I + 1][1], CircleIndex);
          Inc(Position, 2);
          Break;
        end;

      // The first continuation test can read NextPoint before the edge search sets it.
      while (Position < Last + 2) and (Dist(StartPoint, NextPoint) > 0.000001) do
      begin
        if Boundary[Position - 1][0] = CircleIndex then
          CircleIndex := OSWGeometry.Round(Boundary[Position - 1][1])
        else
          CircleIndex := OSWGeometry.Round(Boundary[Position - 1][0]);
        Boundary[Position - 1] := AffineVectorMake(Boundary[Position - 1][0],
          Boundary[Position - 1][1], CircleIndex);
        CurrentPoint := Boundary[Position - 2];
        Point := VectorSubtract(CurrentPoint, Circles[CircleIndex]);
        Point[2] := 0;
        NormalizeVector(Point);
        StartAngle := AngleBySinCos(Point[0], Point[1]);
        StartAngle := OSWGeometry.RadToDeg(StartAngle);
        BestAngle := 3.4e38;
        for I := First to Last do
          if (I - First) mod 2 = 0 then
            if (Dist(Boundary[I], CurrentPoint) > 0.000001) and (I + 1 <= Last) then
              if (Boundary[I + 1][0] = CircleIndex) or (Boundary[I + 1][1] = CircleIndex) then
              begin
                Point := Boundary[I];
                FirstHit := VectorSubtract(Point, Circles[CircleIndex]);
                FirstHit[2] := 0;
                NormalizeVector(FirstHit);
                Angle := AngleBySinCos(FirstHit[0], FirstHit[1]);
                Angle := OSWGeometry.RadToDeg(Angle);
                Delta := StartAngle - Angle;
                if Delta < 0 then Delta := Delta + 360;
                if Delta < BestAngle then
                begin
                  BestAngle := Delta;
                  NextPoint := Point;
                  NextIndex := I;
                end;
              end;
        if Dist(NextPoint, StartPoint) < 0.000001 then
        begin
          Boundary.Insert(Position, StartPoint);
          Boundary.Insert(Position + 1, StartIndices);
          Inc(Position, 2);
          Inc(Last, 2);
          Break;
        end;
        Boundary.Exchange(NextIndex, Position);
        Boundary.Exchange(NextIndex + 1, Position + 1);
        Boundary[Position + 1] := AffineVectorMake(Boundary[Position + 1][0],
          Boundary[Position + 1][1], CircleIndex);
        Inc(Position, 2);
      end;
    end;
  end;

  Position := Last + 1;
  for I := First to Last - 2 do
    if (I - First) mod 2 = 0 then
      if (Boundary[I + 1][0] = Boundary[I + 3][0]) or
         (Boundary[I + 1][0] = Boundary[I + 3][1]) or
         (Boundary[I + 1][1] = Boundary[I + 3][0]) or
         (Boundary[I + 1][1] = Boundary[I + 3][1]) then
      begin
        CircleIndex := OSWGeometry.Round(Boundary[I + 1][2]);
        Boundary.Add(Boundary[I]);
        Boundary.Add(Boundary[I + 2]);
        Boundary.Add(Circles[CircleIndex]);
      end;
  for I := First to Last do Boundary.Delete(First);
end;

function CirclesAroundCircleCount(Radius, OuterRadius: Single): Integer;
var
  Ratio, CosAngle, Angle: Single;
begin
  Ratio := OuterRadius / (Radius + OuterRadius);
  CosAngle := 1 - Sqr(Ratio) * 2;
  Angle := OSWGeometry.ArcCos(CosAngle);
  Result := Floor(Pi * 2 / Angle);
end;

{ @routine $84757C MakeContourOfCircleListExt }
procedure MakeContourOfCircleListExt(Circles: TAffineVectorList; var Boundary: TAffineVectorList);
var
  I, J, K: Integer;
  Isolated, FirstCovered, SecondCovered: Boolean;
  Direction: TAffineVector;
  FirstX, FirstY, SecondX, SecondY, Lower, Upper, Angle: Single;
  Angles: TSingleList;
  Neighbors: TIntegerList;
begin
  Boundary.Clear;
  for I := Circles.Count - 1 downto 0 do
    for J := Circles.Count - 1 downto 0 do
      if (I <> J) and IsCirclesInside(Circles[J][0], Circles[J][1], Circles[J][2],
        Circles[I][0], Circles[I][1], Circles[I][2]) then
        Circles.Delete(I);
  for I := Circles.Count - 1 downto 0 do
  begin
    Isolated := True;
    for J := Circles.Count - 1 downto 0 do
      if (I <> J) and IsCirclesIntersection(Circles[I][0], Circles[I][1], Circles[I][2],
        Circles[J][0], Circles[J][1], Circles[J][2]) then
      begin
        Isolated := False;
        Break;
      end;
    if Isolated then
    begin
      Boundary.Add(Circles[I][0], Circles[I][1], Circles[I][2]);
      Boundary.Add(0, 2 * Pi, 0);
      Circles.Delete(I);
    end;
  end;
  Angles := TSingleList.Create;
  Neighbors := TIntegerList.Create;
  for I := 0 to Circles.Count - 1 do
  begin
    Angles.Clear;
    Neighbors.Clear;
    for J := 0 to Circles.Count - 1 do
      if (I <> J) and IsCirclesIntersection(Circles[I][0], Circles[I][1], Circles[I][2],
        Circles[J][0], Circles[J][1], Circles[J][2]) then
      begin
        CirclesIntersection(Circles[I][0], Circles[I][1], Circles[I][2],
          Circles[J][0], Circles[J][1], Circles[J][2], FirstX, FirstY, SecondX, SecondY);
        FirstCovered := False;
        SecondCovered := False;
        for K := 0 to Circles.Count - 1 do
          if (K <> J) and (K <> I) then
          begin
            if IsPointInCircle(Circles[K][0], Circles[K][1], Circles[K][2], FirstX, FirstY) then
              FirstCovered := True;
            if IsPointInCircle(Circles[K][0], Circles[K][1], Circles[K][2], SecondX, SecondY) then
              SecondCovered := True;
          end;
        if not FirstCovered then
        begin
          MakeVector(Direction, FirstX - Circles[I][0], FirstY - Circles[I][1], 0);
          NormalizeVector(Direction);
          Lower := AngleBySinCos(Direction[1], Direction[0]);
          if Lower < 0 then Lower := 2 * Pi + Lower;
          Angles.Add(Lower);
          Neighbors.Add(J);
        end;
        if not SecondCovered then
        begin
          MakeVector(Direction, SecondX - Circles[I][0], SecondY - Circles[I][1], 0);
          NormalizeVector(Direction);
          Upper := AngleBySinCos(Direction[1], Direction[0]);
          if Upper < 0 then Upper := 2 * Pi + Upper;
          Angles.Add(Upper);
          Neighbors.Add(J);
        end;
      end;
    if Angles.Count > 0 then
    begin
      for J := 0 to Angles.Count - 1 do
        for K := Angles.Count - 1 downto J + 1 do
          if Angles.Get(K - 1) > Angles.Get(K) then
          begin
            Angles.Exchange(K, K - 1);
            Neighbors.Exchange(K, K - 1);
          end;
      Lower := Angles.Get(0);
      Upper := Angles.Get(1);
      MakeVector(Direction, Circles[Neighbors[0]][0] - Circles[I][0],
        Circles[Neighbors[0]][1] - Circles[I][1], 0);
      NormalizeVector(Direction);
      Angle := AngleBySinCos(Direction[1], Direction[0]);
      if Angle < 0 then Angle := 2 * Pi + Angle;
      if IsInRange(Angle, Lower, Upper) then
      begin
        for J := 0 to Angles.Count div 2 - 2 do
        begin
          Boundary.Add(Circles[I][0], Circles[I][1], Circles[I][2]);
          Boundary.Add(Angles.Get(2 * J + 1), Angles.Get(2 * J + 2), 0);
        end;
        Boundary.Add(Circles[I][0], Circles[I][1], Circles[I][2]);
        Boundary.Add(Angles.Get(Angles.Count - 1), Angles.Get(0), 0);
      end
      else
        for J := 0 to Angles.Count div 2 - 1 do
        begin
          Boundary.Add(Circles[I][0], Circles[I][1], Circles[I][2]);
          Boundary.Add(Angles.Get(2 * J), Angles.Get(2 * J + 1), 0);
        end;
    end;
  end;
  Angles.Free;
  Neighbors.Free;
end;
{ @end $84757C }

function WrapText(const Text, LineBreak: AnsiString; const BreakChars: TSysCharSet; Width: Integer): AnsiString;
var
  Column, Position, LineStart, BreakPos, TextLength, BreakLength, ExtraBytes: Integer;
  FoundBreak: Boolean;
  C: Char;

{$IFDEF FPC}
  function CharLength(const S: AnsiString; Index: Integer): Integer;
  begin
    Result := 1;
    if SysLocale.MBCS and (S[Index] in LeadBytes) then
      Result := StrCharLength(PChar(S) + Index - 1);
  end;
{$ENDIF}
begin
  Column := 1;
  Position := 1;
  LineStart := 1;
  BreakPos := 0;
  FoundBreak := False;
  TextLength := Length(Text);
  BreakLength := Length(LineBreak);
  Result := '';
  while Position <= TextLength do
  begin
    C := Text[Position];
    if C in LeadBytes then
    begin
      ExtraBytes := CharLength(Text, Position) - 1;
      Inc(Position, ExtraBytes);
      Inc(Column, ExtraBytes);
    end
    else
    begin
      if C = LineBreak[1] then
      begin
        FoundBreak := StrLComp(Pointer(LineBreak), @Text[Position], BreakLength) = 0;
        if FoundBreak then
        begin
          Inc(Position, BreakLength - 1);
          BreakPos := Position;
        end;
      end;
      if not FoundBreak and (C in BreakChars) then BreakPos := Position;
    end;
    Inc(Position);
    Inc(Column);
    if FoundBreak or ((Column > Width) and (BreakPos > LineStart)) then
    begin
      Column := 1;
      if FoundBreak then Result := Result + Copy(Text, LineStart, BreakPos - LineStart + 1)
      else Result := Result + Copy(Text, LineStart, BreakPos - LineStart);
      if (LineStart <= TextLength) and not FoundBreak then Result := Result + LineBreak;
      Inc(BreakPos);
      LineStart := BreakPos;
      Position := LineStart;
      FoundBreak := False;
    end;
  end;
  Result := Result + Copy(Text, LineStart, MaxInt);
end;

function WrapString(const Text: AnsiString; Width: Integer): AnsiString;
begin
  Result := WrapText(Text, #13#10, [#9, ' '], Width);
end;


function WrapWideString(const Text: WideString; Width: Integer): WideString;
const
  WordDelimiters: WideString = ' .,'#9':;<>?/\|+-*~`''"{}[]()!@#$%^&'; // @addr $8FA7EC
  LineBreak = #13;
var
  I, WordIndex, J: Integer;
  Start, Dest, WordStart, Previous: PWideChar;
  LineWidth, Advance: Single;
  IsBreak: Boolean;
begin
  SetLength(Result, Length(Text) * 2);
  Start := PWideChar(Result);
  Dest := Start;
  WordStart := nil;
  Previous := nil;
  I := 1;
  WordIndex := 1;
  LineWidth := 0;
  while I <= Length(Text) do
  begin
    if Text[I] = LineBreak then
    begin
      Dest^ := LineBreak;
      Inc(Dest);
      WordStart := nil;
      Previous := nil;
      LineWidth := 0;
      I := I + 1;
      Continue;
    end;
    IsBreak := WPos(Text[I], WordDelimiters) > 0;
    if IsBreak then WordStart := nil;
    Advance := 1;
    if Advance <= 0 then
    begin
      I := I + 1;
      Continue;
    end;
    LineWidth := LineWidth + Advance;
    if LineWidth >= Width then
    begin
      if WordStart = Previous then
      begin
        Dest^ := LineBreak;
        Inc(Dest);
        WordStart := nil;
      end
      else if WordStart <> nil then
      begin
        for J := Dest - WordStart downto 1 do WordStart[J] := WordStart[J - 1];
        WordStart^ := LineBreak;
        Dest := WordStart;
        I := WordIndex;
        Inc(Dest);
      end
      else
      begin
        Dest^ := LineBreak;
        Inc(Dest);
      end;
      Previous := WordStart;
      LineWidth := 0;
    end;
    if not IsBreak and (WordStart = nil) then
    begin
      WordStart := Dest;
      WordIndex := I;
      if Previous = nil then Previous := WordStart;
    end;
    Dest^ := Text[I];
    Inc(Dest);
    I := I + 1;
  end;
  SetLength(Result, Dest - Start);
end;

function StrExists(const Source, SubString: AnsiString): Boolean;
begin
  Result := Pos(LowerCase(SubString), LowerCase(Source)) > 0;
end;

{ @routine $848270 ParseVendorGLSLProgram }
procedure ParseVendorGLSLProgram(Source: TStrings);
var
  Last, IfIndex, EndIndex, ElseIndex, First: Integer;

  // @nested $847E88 GetIndexOpOf
  function GetIndexOpOf(Lines: TStrings; const Op: AnsiString;
    First, Last: Integer): Integer; // @addr $847E88
  var
    I: Integer;
  begin
    Result := -1;
    for I := First to Last do
      if Pos(LowerCase(Op), Trim(LowerCase(Lines[I]))) = 1 then
      begin
        Result := I;
        Break;
      end;
  end;

  // @nested $847F38 GetIndicesLogicOf
  function GetIndicesLogicOf(Lines: TStrings; const IfOp, EndOp, ElseOp: AnsiString;
    First, Last: Integer; var IfIndex, EndIndex, ElseIndex: Integer): Boolean; // @addr $847F38
  begin
    IfIndex := GetIndexOpOf(Lines, IfOp, First, Last);
    if IfIndex <> -1 then
    begin
      EndIndex := GetIndexOpOf(Lines, EndOp, IfIndex, Last);
      if EndIndex = -1 then IfIndex := -1;
    end
    else EndIndex := -1;
    Result := (IfIndex >= 0) and (EndIndex >= 0);
    if Result then ElseIndex := GetIndexOpOf(Lines, ElseOp, IfIndex, EndIndex)
    else ElseIndex := -1;
  end;

  function GetOp(const Line, Delimiter, Prefix: AnsiString): AnsiString;
  var
    Text: AnsiString;
    DelimiterPosition: Integer;
  begin
    Text := Trim(Line);
    DelimiterPosition := Pos(Delimiter, Text);
    if (Pos(Prefix, Text) = 1) and (DelimiterPosition > 1) then
      Result := Trim(Copy(Text, 1, DelimiterPosition + 1))
    else Result := '';
  end;

  // @nested $847FD0 GetArg
  function GetArg(const Line, Delimiter, Prefix: AnsiString): AnsiString; // @addr $847FD0
  var
    Text: AnsiString;
    DelimiterPosition: Integer;
  begin
    Text := Trim(Line);
    DelimiterPosition := Pos(Delimiter, Text);
    if (Pos(Prefix, Text) = 1) and (DelimiterPosition > 1) then
      Result := Trim(Copy(Text, DelimiterPosition, Length(Text) - DelimiterPosition + 1))
    else Result := '';
  end;

  // @nested $848078 DoCompareArgVendor
  function DoCompareArgVendor(const Line, Delimiter, Prefix: AnsiString): Boolean; // @addr $848078
  var
    Vendor: AnsiString;
  begin
    Vendor := GetArg(Line, Delimiter, Prefix);
    if SameText(Vendor, 'NVidia') and (GLVendor = dglNVIDIA) then Result := True
    else if SameText(Vendor, 'ATI') and (GLVendor = dglATI) then Result := True
    else if SameText(Vendor, 'Intel') and (GLVendor = dglINTEL) then Result := True
    else if SameText(Vendor, 'VMWare') and (GLVendor = dglVMWARE) then Result := True
    else Result := False;
  end;

  // @nested $848180 DoCommentCodeBlock
  procedure DoCommentCodeBlock(Lines: TStrings; First, Last: Integer; const Comment: AnsiString); // @addr $848180
  var
    I: Integer;
  begin
    for I := First to Last do Lines[I] := Comment + Lines[I];
  end;

  // @nested $848200 DoCommentCodeLine
  procedure DoCommentCodeLine(Lines: TStrings; Index: Integer; const Comment: AnsiString); // @addr $848200
  begin
    Lines[Index] := Comment + Lines[Index];
  end;

begin
  First := 0;
  Last := Source.Count - 1;
  while GetIndicesLogicOf(Source, '#vendor_ifdef', '#vendor_endif', '#vendor_else',
    First, Last, IfIndex, EndIndex, ElseIndex) do
  begin
    if DoCompareArgVendor(Source[IfIndex], ' ', '#vendor_') then
    begin
      if ElseIndex = -1 then
      begin
        DoCommentCodeLine(Source, IfIndex, '//');
        DoCommentCodeLine(Source, EndIndex, '//');
      end
      else
      begin
        DoCommentCodeLine(Source, IfIndex, '//');
        DoCommentCodeBlock(Source, ElseIndex, EndIndex, '//');
      end;
    end
    else if ElseIndex = -1 then
      DoCommentCodeBlock(Source, IfIndex, EndIndex, '//')
    else
    begin
      DoCommentCodeBlock(Source, IfIndex, ElseIndex, '//');
      DoCommentCodeLine(Source, EndIndex, '//');
    end;
    First := EndIndex + 1;
  end;
end;
{ @end $848270 }

{ @routine $848410 ParseVendorGLSLProgramString }
procedure ParseVendorGLSLProgram(var Source: AnsiString); // @identity ParseVendorGLSLProgramString
var
  Lines: TStringList;
begin
  Lines := TStringList.Create;
  Lines.Text := Source;
  ParseVendorGLSLProgram(Lines);
  Source := Lines.Text;
  Lines.Free;
end;
{ @end $848410 }

{ @routine $848484 IsStrANumber }
function IsStrANumber(const Text: AnsiString): Boolean;
var
  Cursor: PChar;
begin
  Result := False;
  Cursor := PChar(Text);
  while Cursor^ <> #0 do
  begin
    if not (Cursor^ in ['0'..'9']) then
      Exit;
    Inc(Cursor);
  end;
  Result := True;
end;
{ @end $848484 }

{ @routine $8484AC TwoInt32ToInt64 }
function TwoInt32ToInt64(HighPart, LowPart: Integer): Int64;
var
  Parts: Int64Rec;
  PackedValue: Int64 absolute Parts;
begin
  Parts.Hi := HighPart;
  Parts.Lo := LowPart;
  Result := PackedValue;
end;
{ @end $8484AC }

{ @routine $8484D0 Int64ToTwoInt32 }
procedure Int64ToTwoInt32(Value: Int64; var HighPart, LowPart: Integer);
begin
  HighPart := TInt64Parts(Value)[1];
  LowPart := TInt64Parts(Value)[0];
end;
{ @end $8484D0 }

{ @routine $8484E4 TwoInt16ToInt32 }
function TwoInt16ToInt32(Low, High: SmallInt): Integer;
begin
  TIntegerWords(Result)[0] := Low;
  TIntegerWords(Result)[1] := High;
end;
{ @end $8484E4 }

procedure Int32ToTwoInt16(Value: Integer; var Low, High: SmallInt);
begin
  Low := TIntegerWords(Value)[0];
  High := TIntegerWords(Value)[1];
end;

{ @routine $8484F8 Int32ToInt16 }
function Int32ToInt16(Value, Index: Integer): SmallInt;
begin
  Result := TIntegerWords(Value)[Index];
end;
{ @end $8484F8 }

{ @routine $848508 TwoInt8ToInt16 }
function TwoInt8ToInt16(Low, High: ShortInt): SmallInt;
begin
  TSmallIntBytes(Result)[0] := Low;
  TSmallIntBytes(Result)[1] := High;
end;
{ @end $848508 }

procedure Int16ToTwoInt8(Value: SmallInt; var Low, High: ShortInt);
begin
  Low := TSmallIntBytes(Value)[0];
  High := TSmallIntBytes(Value)[1];
end;

{ @routine $84851C Int16ToInt8 }
function Int16ToInt8(Value: SmallInt; Index: Integer): ShortInt;
begin
  Result := TSmallIntBytes(Value)[Index];
end;
{ @end $84851C }

// @unit-initialization $848574
// @unit-finalization $84852C
function CalcHash(Data: Pointer; Size: Integer): Integer;
{$IFDEF CPUX86_64}
var
  P: PByte;
  Acc, Val: Cardinal;
  I: Integer;
  Shift, S: Byte;
begin
  Acc := 0;
  if (Data <> nil) and (Size > 0) then
  begin
    P := PByte(Data);
    Shift := 0;
    for I := 0 to Size - 1 do
    begin
      Val := Cardinal(P^);
      Inc(P);
      S := Shift and 31;
      if S <> 0 then
        Val := (Val shl S) or (Val shr (32 - S));
      Acc := Acc xor Val;
      Inc(Shift);
    end;
  end;
  Result := Integer(Acc);
end;
{$ELSE}
asm
  PUSH EBX
  PUSH ESI
  PUSH EDI
  MOV ESI, Data
  XOR EBX, EBX
  OR ESI, ESI
  JZ @@Done
  MOV EDX, Size
  OR EDX, EDX
  JZ @@Done
  XOR ECX, ECX
@@Next:
  XOR EAX, EAX
  MOV AL, [ESI]
  INC ESI
  ROL EAX, CL
  XOR EBX, EAX
  INC ECX
  DEC EDX
  JNZ @@Next
@@Done:
  MOV EAX, EBX
  POP EDI
  POP ESI
  POP EBX
end;
{$ENDIF}

function StringReplaceExt(const Source, OldPattern, NewPattern: AnsiString): AnsiString;
var
  SearchText, SearchPattern, Remaining: AnsiString;
  Index: Integer;
begin
  SearchText := Source;
  SearchPattern := OldPattern;
  Remaining := Source;
  Result := '';
  while SearchText <> '' do
  begin
    Index := AnsiPos(SearchPattern, SearchText);
    if Index = 0 then
    begin
      Result := Result + Remaining;
      Break;
    end;
    Result := Result + Copy(Remaining, 1, Index - 1) + NewPattern;
    Remaining := Copy(Remaining, Index + Length(OldPattern), MaxInt);
    SearchText := Copy(SearchText, Index + Length(SearchPattern), MaxInt);
  end;
end;

{$IFDEF LINUX}
function CheckFileAccess(const FileName: AnsiString; Mode: Cardinal): Cardinal;
begin
  Result := $1FF;
end;

function FileInUse(FileName: AnsiString): Boolean;
var
  Handle: Integer;
begin
  Result := False;
  if FileExistsUTF8(FileName) then
  begin
    // The Linux version opens an existing file with FileCreate, which truncates it.
    Handle := FileCreate(PChar(FileName));
    Result := False;
    FileClose(Handle);
  end;
end;
{$ENDIF}

end.

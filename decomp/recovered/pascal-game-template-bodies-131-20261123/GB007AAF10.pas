unit GB007AAF10;
interface
type
TReader = class(TObject)
  function dep_008959F8(const Name: string): TReader;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TReader;
  function dep_00896B1C(const Name: string; Def: Single): Single;
  function dep_008967B4(const Name: string; Def: Boolean): Boolean;
end;
PXCameraInfo = ^TXCameraInfo;
TXCameraInfo = record
  Name: string[20];
  TargetX, TargetY, TargetZ, PosX, PosY, PosZ, DirX, DirY, DirZ, UpX, UpY, UpZ, FocalLength, DepthOfView, MoveSpeedToMark, TurnSpeedToMark: Single;
  RelativeMarkQuarter: Byte;
  MoveToMarkObject, TurnToMarkObject, Tracking: Boolean;
  TrackingDistance, TrackingOffsetX, TrackingOffsetY, TrackingOffsetZ: Single;
  MarkCustomName, MarkPlayerName: string;
  AutoRayCast: Boolean;
end;
TX = class(TObject)
  Pad4: array[4..$13] of Byte;
  F14: TXCameraInfo;
  Pad8C: array[$8C..$10F] of Byte;
  F110: Boolean;
  F114: Single;
  procedure dep_007AA008;
  procedure dep_007A9ED8(P: PXCameraInfo);
  procedure dep_00424BA4(P: Pointer);
  function dep_00424D50(I: Integer): PXCameraInfo;
  procedure dep_007AA23C(P: PXCameraInfo);
  procedure sub_007AAF10(Node: TReader; Reset: Boolean);
end;
implementation
function TReader.dep_008959F8(const Name: string): TReader; begin Result := nil; end;
function TReader.dep_008959B0: Integer; begin Result := 0; end;
function TReader.dep_00895D5C(I: Integer): TReader; begin Result := nil; end;
function TReader.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TReader.dep_008967B4(const Name: string; Def: Boolean): Boolean; begin Result := False; end;
procedure TX.dep_007AA008; begin end;
procedure TX.dep_007A9ED8(P: PXCameraInfo); begin end;
procedure TX.dep_00424BA4(P: Pointer); begin end;
function TX.dep_00424D50(I: Integer): PXCameraInfo; begin Result := nil; end;
procedure TX.dep_007AA23C(P: PXCameraInfo); begin end;
procedure TX.sub_007AAF10(Node: TReader; Reset: Boolean);
var Reader: TReader;

  procedure dep_007AAA2C(R: PXCameraInfo); begin Reader := nil; end;
var Lst: TReader; I: Integer; B: Boolean; M: PXCameraInfo;
begin
  
  if Node = nil then Exit;
  if Reset then dep_007AA008;
  Lst := Node.dep_008959F8('Cameras');
  if Lst <> nil then
    for I := 0 to Lst.dep_008959B0 - 1 do begin
      Reader := Lst.dep_00895D5C(I);
      New(M);
      dep_007A9ED8(M);
      dep_007AAA2C(M);
      dep_00424BA4(M);
    end;
  F110 := Node.dep_008967B4('SmoothingChange', False);
  F114 := Node.dep_00896B1C('SmoothingTime', 0);
  if Lst.dep_008959B0 > 0 then begin
    B := F110;
    F110 := False;
    dep_007AA23C(dep_00424D50(0));
    F110 := B;
  end else begin
    dep_007A9ED8(@F14);
    dep_007AA23C(@F14);
  end;
end;
end.

unit XMisc;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWVectorLists, OSWGui, XTypes, XCollisionMask, XTrigger;

function EXTFromFileName(const FileName: string): string; // @009C2ABC
function ExtractFileName(const FileName: string): string; // @009C2AE0
function OptimizeFilePath(const S, S2: string): string; // @009C2B38
function ApplicationRelFilePath(const FileName: string): string; // @009C2BF4
function FileCreateValid(const FileName: string): Boolean; // @009C2C74
function LoadStrStreamSafe(Stream: TStream): string; // @009C2CA8
function LoadStrStream(Stream: TStream): string; // @009C2D14
procedure SaveStrStream(Stream: TStream; Value: string); // @009C2D58
function LoadwStrStream(St: TStream): WideString; // @009C2DCC
function IsStrStream(Stream: TStream; Name: string; AdvanceOnMatch: Boolean): Boolean; // @009C2E10
function LoadInt32Stream(Stream: TStream): Integer; // @009C2ED8
procedure SaveInt32Stream(Stream: TStream; Value: Integer); // @009C2EF8
function SeekToEndOfStrStream(Stream: TStream; S: string): Boolean; // @009C2F10
function StringTovAlign(const S: string): TOSWVAlign; // @009C31BC
function StringTohAlign(const S: string): TOSWHAlign; // @009C31F4
function StringToPickingMode(const S: string): TXSelectionPickingMode; // @009C322C
function CollisionBoundingModeToString(Mode: TXCollisionBoundingMode): string; // @009C3244
function StringToCollisionBoundingMode(const S: string): TXCollisionBoundingMode; // @009C3264
function CollisionBoundingDataToString(Mode: TXCollisionBoundingData): string; // @009C329C
function StringToCollisionBoundingData(const S: string): TXCollisionBoundingData; // @009C32BC
function CollisionBoundingSpaceToString(Mode: TXCollisionBoundingSpace): string; // @009C32F4
function StringToCollisionBoundingSpace(const S: string): TXCollisionBoundingSpace; // @009C3314
function OffsetCollideOptionToString(Mode: TXOffsetCollideOption): string; // @009C3504
function StringToOffsetCollideOption(const S: string): TXOffsetCollideOption; // @009C3524
function TriggerEventTypeToString(Mode: TXTriggerEventType): string; // @009C355C
function StringToTriggerEventType(const S: string): TXTriggerEventType; // @009C357C
function TriggerEventModeToString(Mode: TXTriggerEventMode): string; // @009C3594
function StringToTriggerEventMode(const S: string): TXTriggerEventMode; // @009C35B4
function StringToTestCollisionPriorityOption(const S: string): TXCollisionTestPriorityOption; // @009C35CC
function GetArrowStartAngle(const First, Last: TAffineVector; Speed: Single): Single; // @009C35E4
function GetArrowStartSpeed(const V, V2: TAffineVector; Angle: Single): Single; // @009C3788
function VectorAsString(const V: TVector): string; overload; // @009C384C
function VectorAsString(const V: TAffineVector): string; overload; // @009C38E8
procedure MakeContourOfCircleListEXT(Points: TAffineVectorList; var Outline: TAffineVectorList); // @009C3968
procedure ParseVendorGlslProgram(List: TStrings); overload; // @009C465C
procedure ParseVendorGlslProgram(var S: string); overload; // @009C47FC
function IsStraNumber(const S: string): Boolean; // @009C4870
function TwoInt16ToInt32(AValue, AValue2: SmallInt): Integer; // @009C48D0
function TwoInt8ToInt16(AValue, AValue2: ShortInt): SmallInt; // @009C48F4

implementation


function EXTFromFileName(const FileName: string): string; {@009C2ABC}
begin
end;

function ExtractFileName(const FileName: string): string; {@009C2AE0}
begin
end;

function OptimizeFilePath(const S, S2: string): string; {@009C2B38}
begin
end;

function ApplicationRelFilePath(const FileName: string): string; {@009C2BF4}
begin
end;

function FileCreateValid(const FileName: string): Boolean; {@009C2C74}
begin
end;

function LoadStrStreamSafe(Stream: TStream): string; {@009C2CA8}
begin
end;

function LoadStrStream(Stream: TStream): string; {@009C2D14}
begin
end;

procedure SaveStrStream(Stream: TStream; Value: string); {@009C2D58}
begin
end;

function LoadwStrStream(St: TStream): WideString; {@009C2DCC}
begin
end;

function IsStrStream(Stream: TStream; Name: string; AdvanceOnMatch: Boolean): Boolean; {@009C2E10}
begin
end;

function LoadInt32Stream(Stream: TStream): Integer; {@009C2ED8}
begin
end;

procedure SaveInt32Stream(Stream: TStream; Value: Integer); {@009C2EF8}
begin
end;

function SeekToEndOfStrStream(Stream: TStream; S: string): Boolean; {@009C2F10}
begin
end;

function StringTovAlign(const S: string): TOSWVAlign; {@009C31BC}
begin
end;

function StringTohAlign(const S: string): TOSWHAlign; {@009C31F4}
begin
end;

function StringToPickingMode(const S: string): TXSelectionPickingMode; {@009C322C}
begin
end;

function CollisionBoundingModeToString(Mode: TXCollisionBoundingMode): string; {@009C3244}
begin
end;

function StringToCollisionBoundingMode(const S: string): TXCollisionBoundingMode; {@009C3264}
begin
end;

function CollisionBoundingDataToString(Mode: TXCollisionBoundingData): string; {@009C329C}
begin
end;

function StringToCollisionBoundingData(const S: string): TXCollisionBoundingData; {@009C32BC}
begin
end;

function CollisionBoundingSpaceToString(Mode: TXCollisionBoundingSpace): string; {@009C32F4}
begin
end;

function StringToCollisionBoundingSpace(const S: string): TXCollisionBoundingSpace; {@009C3314}
begin
end;

function OffsetCollideOptionToString(Mode: TXOffsetCollideOption): string; {@009C3504}
begin
end;

function StringToOffsetCollideOption(const S: string): TXOffsetCollideOption; {@009C3524}
begin
end;

function TriggerEventTypeToString(Mode: TXTriggerEventType): string; {@009C355C}
begin
end;

function StringToTriggerEventType(const S: string): TXTriggerEventType; {@009C357C}
begin
end;

function TriggerEventModeToString(Mode: TXTriggerEventMode): string; {@009C3594}
begin
end;

function StringToTriggerEventMode(const S: string): TXTriggerEventMode; {@009C35B4}
begin
end;

function StringToTestCollisionPriorityOption(const S: string): TXCollisionTestPriorityOption; {@009C35CC}
begin
end;

function GetArrowStartAngle(const First, Last: TAffineVector; Speed: Single): Single; {@009C35E4}
begin
end;

function GetArrowStartSpeed(const V, V2: TAffineVector; Angle: Single): Single; {@009C3788}
begin
end;

function VectorAsString(const V: TVector): string;
begin
  Result := Format('(%.3f; %.3f; %.3f; %.3f)', [V[0], V[1], V[2], V[3]]);
end;

function VectorAsString(const V: TAffineVector): string;
begin
  Result := Format('(%.3f; %.3f; %.3f)', [V[0], V[1], V[2]]);
end;

procedure MakeContourOfCircleListEXT(Points: TAffineVectorList; var Outline: TAffineVectorList); {@009C3968}
begin
end;

procedure ParseVendorGlslProgram(List: TStrings); {@009C465C}
begin
end;

procedure ParseVendorGlslProgram(var S: string); {@009C47FC}
begin
end;

function IsStraNumber(const S: string): Boolean; {@009C4870}
begin
end;

function TwoInt16ToInt32(AValue, AValue2: SmallInt): Integer; {@009C48D0}
begin
end;

function TwoInt8ToInt16(AValue, AValue2: ShortInt): SmallInt; {@009C48F4}
begin
end;

end.

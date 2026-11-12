unit SpatialBounds91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,Classes,ScriptNative80,SpatialQuery91,SpatialOptions91;
type
 PMatrixBounds91=^TMatrix4;
 TBoundsPartition91=class(TObject)Gap004:array[0..328]of Byte;AxisX,AxisY:Byte;end;
 TSpatialSphere91=record Position:TSpatialVector91;CustomRadius:Single;end;
 TBoundsScale91=class(TObject)function Position:TSpatialVector91;end;
 TBoundsOwner91=class(TObject)
  Gap004:array[0..75]of Byte;Scale:TBoundsScale91;
  procedure Slot00;virtual;abstract;
  procedure Slot04;virtual;abstract;
  procedure Slot08;virtual;abstract;
  procedure Slot0C;virtual;abstract;
  procedure Slot10;virtual;abstract;
  procedure Slot14;virtual;abstract;
  procedure Slot18;virtual;abstract;
  procedure Slot1C;virtual;abstract;
  procedure Slot20;virtual;abstract;
  procedure Slot24;virtual;abstract;
  procedure Slot28;virtual;abstract;
  procedure Slot2C;virtual;abstract;
  procedure Slot30;virtual;abstract;
  procedure Slot34;virtual;abstract;
  procedure Slot38;virtual;abstract;
  procedure Slot3C;virtual;abstract;
  procedure Slot40;virtual;abstract;
  procedure Slot44;virtual;abstract;
  procedure Slot48;virtual;abstract;
  procedure Slot4C;virtual;abstract;
  procedure Slot50;virtual;abstract;
  procedure Slot54;virtual;abstract;
  function LocalBox:TSpatialBox91;virtual;abstract;
  function NativeRadius:Single;
  function Cube:TCube;
  function Matrix:PMatrixBounds91;
  function Position:PSpatialVector91;
 end;
 TSpatialBounds91=class(TObject)
  Partition:TBoundsPartition91;Reserved008:Integer;Owner:TBoundsOwner91;
  Gap010:array[0..23]of Byte;Enabled:Boolean;Gap029:array[0..6]of Byte;
  Mode,DataKind,Space:Byte;Gap033:Byte;BoxValue:TSpatialBox91;CustomRadius:Single;EffectiveRadius:Single;
  Gap054:array[0..35]of Byte;Order:Integer;Flags:TSpatialOptions91;
  function HasBox:Boolean;
  function UsesCameraCollision:Boolean;
  function BypassesCull:Boolean;
  function UsesCustomTransform:Boolean;
  function Bounds:TSpatialBox91;
  function Cube:TCube;
  procedure Save(Stream:TStream);
  function OriginalBounds:TSpatialBox91;
  function OriginalWorldBounds:TSpatialBox91;
  function OriginalSphere:TSpatialSphere91;
  function OriginalRadius:Single;
  function OriginalRectangle:TSpatialRect91;
 end;
procedure TransformBoundsCube91(var Cube:TCube;const Matrix:TMatrix4);
procedure SubtractBoundsPosition91(var Box:TSpatialBox91;const Position:TSpatialVector91);
procedure BoundsToCube91(const Box:TSpatialBox91;var Cube:TCube);
procedure CanonicalBounds91(var Box:TSpatialBox91);
procedure WriteBoundsVersion91(Stream:TStream;Version:Integer);
implementation
function TBoundsOwner91.NativeRadius:Single;begin raise Exception.Create('Native owner radius boundary');end;
function TBoundsScale91.Position:TSpatialVector91;begin raise Exception.Create('Native scale position boundary');end;
function TBoundsOwner91.Cube:TCube;begin raise Exception.Create('Native owner cube boundary');end;
function TBoundsOwner91.Matrix:PMatrixBounds91;begin raise Exception.Create('Native owner matrix pointer boundary');end;
function TBoundsOwner91.Position:PSpatialVector91;begin raise Exception.Create('Native owner position pointer boundary');end;
function TSpatialBounds91.HasBox:Boolean;begin raise Exception.Create('Native box flag boundary');end;
function TSpatialBounds91.UsesCameraCollision:Boolean;begin raise Exception.Create('Native radius flag boundary');end;
function TSpatialBounds91.BypassesCull:Boolean;begin raise Exception.Create('Native index flag boundary');end;
function TSpatialBounds91.UsesCustomTransform:Boolean;begin raise Exception.Create('Native scale flag boundary');end;
function TSpatialBounds91.Bounds:TSpatialBox91;begin if soCustomBox in Flags then Result:=BoxValue else Result:=Owner.LocalBox;end;
procedure TransformBoundsCube91(var Cube:TCube;const Matrix:TMatrix4);begin raise Exception.Create('Native cube transform boundary');end;
procedure SubtractBoundsPosition91(var Box:TSpatialBox91;const Position:TSpatialVector91);begin raise Exception.Create('Native box position subtraction boundary');end;
procedure BoundsToCube91(const Box:TSpatialBox91;var Cube:TCube);begin raise Exception.Create('Native box to cube boundary');end;
procedure CanonicalBounds91(var Box:TSpatialBox91);begin raise Exception.Create('Native canonical box boundary');end;
procedure WriteBoundsVersion91(Stream:TStream;Version:Integer);begin raise Exception.Create('Native stream version boundary');end;
function TSpatialBounds91.Cube:TCube;
var Box:TSpatialBox91;Scale:TSpatialVector91;I:Integer;
begin
 if HasBox then begin
  Box:=Bounds;
  if UsesCustomTransform then begin
   Scale:=Owner.Scale.Position;
   for I:=0 to 2 do if Scale[I]<>0 then begin Box.Min[I]:=Box.Min[I]/Scale[I];Box.Max[I]:=Box.Max[I]/Scale[I];end;
   CanonicalBounds91(Box);BoundsToCube91(Box,Result);TransformBoundsCube91(Result,Owner.Matrix^);
  end else begin SubtractBoundsPosition91(Box,Owner.Position^);BoundsToCube91(Box,Result);end;
 end else begin Result:=Owner.Cube;TransformBoundsCube91(Result,Owner.Matrix^);end;
end;
procedure TSpatialBounds91.Save(Stream:TStream);
var Flag:Boolean;
begin
 Stream.Write(Enabled,1);Stream.Write(Mode,1);Stream.Write(DataKind,1);Stream.Write(Space,1);
 Stream.Write(BoxValue,24);Stream.Write(CustomRadius,4);
 Flag:=HasBox;Stream.Write(Flag,1);Flag:=UsesCameraCollision;Stream.Write(Flag,1);
 Stream.Write(EffectiveRadius,4);Stream.Write(Order,4);
 Flag:=BypassesCull;Stream.Write(Flag,1);Flag:=UsesCustomTransform;Stream.Write(Flag,1);
 WriteBoundsVersion91(Stream,2);
end;
function TSpatialBounds91.OriginalBounds:TSpatialBox91;
begin if DataKind=0 then Result:=Owner.LocalBox else Result:=BoxValue;end;
function TSpatialBounds91.OriginalWorldBounds:TSpatialBox91;
begin Result:=OriginalBounds;SubtractBoundsPosition91(Result,Owner.Position^);end;
function TSpatialBounds91.OriginalSphere:TSpatialSphere91;
begin CopySpatial91(Result.Position,Owner.Position^);Result.CustomRadius:=OriginalRadius;end;
function TSpatialBounds91.OriginalRadius:Single;
begin if DataKind=0 then Result:=Owner.NativeRadius else Result:=CustomRadius;end;
function TSpatialBounds91.OriginalRectangle:TSpatialRect91;
var Box:TSpatialBox91;
begin
 Box:=OriginalBounds;SubtractBoundsPosition91(Box,Owner.Position^);
 Result.Left:=Box.Min[Partition.AxisX];Result.Top:=Box.Min[Partition.AxisY];
 Result.Right:=Box.Max[Partition.AxisX];Result.Bottom:=Box.Max[Partition.AxisY];
end;
end.

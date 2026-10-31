unit C3DecalIO;
interface
uses Classes,SysUtils,C3StateWire;
type TVector4=record X,Y,Z,W:Single;end;
 TPositionView=class procedure SetComponent(Index:Integer;Value:Single);end;
 TMaterialView=class procedure SetName(const Value:AnsiString);end;
 TDecal=class
  Gap004:array[0..$3F]of Byte;
  Position:TPositionView;
  Gap048:array[0..$57]of Byte;
  Material:TMaterialView;
  Gap0A4:array[0..$3]of Byte;
  Name:AnsiString;
  Gap0AC:array[0..$3]of Byte;
  ValueB0:Single;
  ValueB4:Single;
  ValueB8:Single;
  ValueBC:Single;
  Gap0C0:array[0..$3]of Byte;
  ValueC4:Single;
  ValueC8:Single;
  Gap0CC:array[0..$3]of Byte;
  ValueD0:Single;
  ValueD4:Single;
  Gap0D8:array[0..$F]of Byte;
  ValueE8:Single;
  Gap0EC:array[0..$1F]of Byte;
  Value10C:Single;
  Flag110:Byte;
  Flag111:Byte;
  Flag112:Byte;
  Flag113:Byte;
  Flag114:Byte;
  Gap115:array[0..$A]of Byte;
  Vector120:TVector4;
  Gap130:array[0..$B]of Byte;
  Text13C:AnsiString;
  Text140:AnsiString;
  Text144:AnsiString;
  Text148:AnsiString;
  procedure Load(Stream:TStream);procedure Reload;
 end;
implementation
procedure Boundary;begin raise Exception.Create('Retained native decal boundary');end;
procedure TPositionView.SetComponent(Index:Integer;Value:Single);begin Boundary;end;
procedure TMaterialView.SetName(const Value:AnsiString);begin Boundary;end;
procedure TDecal.Reload;begin Boundary;end;
procedure TDecal.Load(Stream:TStream);
var S:Single;
begin
 if Stream<>nil then begin
  Stream.Read(ValueB0,4);Stream.Read(ValueB4,4);Stream.Read(S,4);Position.SetComponent(0,S);Stream.Read(S,4);Position.SetComponent(2,S);
  Stream.Read(S,4);ValueB8:=S;Stream.Read(S,4);ValueBC:=S;Stream.Read(S,4);ValueC4:=S;Stream.Read(S,4);ValueC8:=S;Stream.Read(S,4);ValueD0:=S;Stream.Read(S,4);ValueD4:=S;
  Stream.Read(ValueE8,4);Stream.Read(Value10C,4);Stream.Read(Flag110,1);Stream.Read(Flag111,1);Stream.Read(Flag112,1);Stream.Read(Flag113,1);Stream.Read(Flag114,1);Stream.Read(Vector120,16);
  Material.SetName(ReadString(Stream));Name:=ReadString(Stream);Text13C:=ReadString(Stream);Text140:=ReadString(Stream);Text144:=ReadString(Stream);Text148:=ReadString(Stream);Reload;
 end;
end;
end.

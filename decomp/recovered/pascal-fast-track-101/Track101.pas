unit Track101;
interface
uses Classes;
type
 TCoordinate101=class
 private Pad004:array[0..$17]of Byte;
 public X,Y,Z:Single;
  procedure SetComponentNative(Index:Integer;Value:Single);
 end;
 TTrackPoint101=class
 private Pad004:Integer;
 public Flag08,Flag09,Flag0A,Flag0B,Flag0C:Boolean;
 private Pad00D:array[0..2]of Byte;
 public Position,Target:TCoordinate101;Value18,Value1C,Value20,Value24:Single;
  procedure ReadFromStream(Stream:TStream);
  procedure WriteToStream(Stream:TStream);
 end;
 TTrack101=class
 private Pad004:array[0..7]of Byte;
 public Points:TList;
 private Pad010:array[0..$b]of Byte;
 public CurrentIndex:Integer;
 private Pad020:array[0..$13]of Byte;
 public FirstIndex,LastIndex:Integer;
  function GetCount:Integer;
  procedure SetCurrentIndex(Value:Integer);
  function GetFirstIndex:Integer;
  function GetLastIndex:Integer;
 end;
implementation
procedure TTrackPoint101.ReadFromStream(Stream:TStream);
var Value:Single;
begin
 if Stream<>nil then begin
 Stream.Read(Flag08,1);
 Stream.Read(Flag09,1);
 Stream.Read(Flag0A,1);
 Stream.Read(Flag0B,1);
 Stream.Read(Flag0C,1);
 Stream.Read(Value,4);Position.SetComponentNative(0,Value);
 Stream.Read(Value,4);Position.SetComponentNative(1,Value);
 Stream.Read(Value,4);Position.SetComponentNative(2,Value);
 Stream.Read(Value,4);Target.SetComponentNative(0,Value);
 Stream.Read(Value,4);Target.SetComponentNative(1,Value);
 Stream.Read(Value,4);Target.SetComponentNative(2,Value);
 Stream.Read(Value18,4);
 Stream.Read(Value1C,4);
 Stream.Read(Value20,4);
 Stream.Read(Value24,4);
 end;
end;
procedure TTrackPoint101.WriteToStream(Stream:TStream);
var Value:Single;
begin
 if Stream<>nil then begin
 Stream.Write(Flag08,1);
 Stream.Write(Flag09,1);
 Stream.Write(Flag0A,1);
 Stream.Write(Flag0B,1);
 Stream.Write(Flag0C,1);
 Value:=Position.X;Stream.Write(Value,4);
 Value:=Position.Y;Stream.Write(Value,4);
 Value:=Position.Z;Stream.Write(Value,4);
 Value:=Target.X;Stream.Write(Value,4);
 Value:=Target.Y;Stream.Write(Value,4);
 Value:=Target.Z;Stream.Write(Value,4);
 Stream.Write(Value18,4);
 Stream.Write(Value1C,4);
 Stream.Write(Value20,4);
 Stream.Write(Value24,4);
 end;
end;
function TTrack101.GetCount:Integer;
begin if Points<>nil then Result:=Points.Count else Result:=0;end;
procedure TTrack101.SetCurrentIndex(Value:Integer);
begin if Value>=0 then begin if Value>=GetCount then CurrentIndex:=GetCount-1 else CurrentIndex:=Value;end else CurrentIndex:=-1;end;
function TTrack101.GetFirstIndex:Integer;
begin if FirstIndex<0 then Result:=0 else Result:=FirstIndex;end;
function TTrack101.GetLastIndex:Integer;
begin if GetCount=0 then Result:=0 else if LastIndex>=GetCount then Result:=GetCount-1 else Result:=LastIndex;end;
procedure TCoordinate101.SetComponentNative(Index:Integer;Value:Single);begin end;
end.

unit C3ChildStreams;
// Native prefix views. Source metadata and service facades are never installed.
interface
uses Classes,SysUtils;
type TChildOperation=(coMovementClear,coFindMember,coMemberIndex,coResizeGrid,coReadCell,coWriteCell);
 TChildHook=function(Op:TChildOperation;Instance:TObject;A,B,C:Pointer):Pointer;
 TMemberRows=array of array of TObject;
 TMovementOwner=class function FindMember(ID:Integer):TObject;function MemberIndex(Member:TObject):Integer;end;
 TMovement=class
 Cells:TMemberRows;Value008:Boolean;Gap009:array[0..2]of Byte;Value00C,Value010:Integer;
 Width,Height:Integer;Value01C,Value01D:Boolean;Gap01E:array[0..1]of Byte;
 Owner:TMovementOwner;Gap024:array[0..11]of Byte;Value030,Value034:Integer;
 Value038,Value039:Boolean;Gap03A:array[0..1]of Byte;
 FirstX,LastX,LastY,FirstY,Value04C,Value050,Value054,Value058:Integer;
 procedure Clear;procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TBinaryFormation=class
 Gap004:Integer;Width,Height:Integer;Enabled:Boolean;
 procedure Resize(Rows,Columns:Integer);function Cell(Row,Column:Integer):Boolean;procedure SetCell(Row,Column:Integer;Value:Boolean);
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TAxis=(axisX,axisY,axisZ);TAxes=set of TAxis;
 TFormation=class
 Gap004:Integer;Items:TBinaryFormation;Gap00C:array[0..7]of Byte;
 Value014:Single;Gap018:Integer;Value01C,Value020:Single;
 Rotation,Translation,Scale:TAxes;Value027,Value028,Value029:Boolean;
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
var ChildHook:TChildHook;
implementation
function Service(Op:TChildOperation;Instance:TObject;A,B,C:Pointer):Pointer;
begin if not Assigned(ChildHook)then raise Exception.Create('Child fixture hook required');Result:=ChildHook(Op,Instance,A,B,C);end;
procedure TMovement.Clear;begin Service(coMovementClear,Self,nil,nil,nil);end;
function TMovementOwner.FindMember(ID:Integer):TObject;begin Result:=TObject(Service(coFindMember,Self,Pointer(ID),nil,nil));end;
function TMovementOwner.MemberIndex(Member:TObject):Integer;begin Result:=Integer(Service(coMemberIndex,Self,Member,nil,nil));end;
procedure TBinaryFormation.Resize(Rows,Columns:Integer);begin Service(coResizeGrid,Self,Pointer(Rows),Pointer(Columns),nil);end;
function TBinaryFormation.Cell(Row,Column:Integer):Boolean;begin Result:=Boolean(Service(coReadCell,Self,Pointer(Row),Pointer(Column),nil));end;
procedure TBinaryFormation.SetCell(Row,Column:Integer;Value:Boolean);begin Service(coWriteCell,Self,Pointer(Row),Pointer(Column),Pointer(Ord(Value)));end;
procedure TMovement.Load(Stream:TStream);
var Row,Column,ID:Integer;
begin
 Clear;
 Stream.Read(Width,4);
 Stream.Read(Height,4);
 Stream.Read(Value01D,1);
 Stream.Read(Value008,1);
 Stream.Read(Value00C,4);
 Stream.Read(Value010,4);
 Stream.Read(Value01C,1);
 Stream.Read(Value030,4);
 Stream.Read(Value034,4);
 Stream.Read(Value038,1);
 Stream.Read(Value039,1);
 SetLength(Cells,Height,Width);
 FirstX:=0;LastX:=Width-1;FirstY:=0;LastY:=Height-1;
 Value04C:=-1;Value050:=-1;Value054:=-1;Value058:=-1;
 for Row:=0 to Height-1 do for Column:=0 to Width-1 do begin
  Stream.Read(ID,4);if ID<>-1 then Cells[Row,Column]:=Owner.FindMember(ID);
 end;
end;
procedure TMovement.Save(Stream:TStream);
var Row,Column,ID:Integer;
begin
 Stream.Write(Width,4);
 Stream.Write(Height,4);
 Stream.Write(Value01D,1);
 Stream.Write(Value008,1);
 Stream.Write(Value00C,4);
 Stream.Write(Value010,4);
 Stream.Write(Value01C,1);
 Stream.Write(Value030,4);
 Stream.Write(Value034,4);
 Stream.Write(Value038,1);
 Stream.Write(Value039,1);
 for Row:=0 to Height-1 do for Column:=0 to Width-1 do begin
  if Cells[Row,Column]=nil then ID:=-1 else ID:=Owner.MemberIndex(Cells[Row,Column]);
  Stream.Write(ID,4);
 end;
end;
procedure TBinaryFormation.Load(Stream:TStream);
var Rows,Columns,Row,Column:Integer;Value:Boolean;
begin
 if Stream<>nil then begin
  Stream.Read(Rows,4);Stream.Read(Columns,4);Resize(Rows,Columns);
  for Row:=0 to Height-1 do for Column:=0 to Width-1 do begin
   Stream.Read(Value,1);SetCell(Row,Column,Value);
  end;
  Stream.Read(Enabled,1);
 end;
end;
procedure TBinaryFormation.Save(Stream:TStream);
var Row,Column:Integer;Value:Boolean;
begin
 if Stream<>nil then begin
  Stream.Write(Height,4);Stream.Write(Width,4);
  for Row:=0 to Height-1 do for Column:=0 to Width-1 do begin
   Value:=Cell(Row,Column);Stream.Write(Value,1);
  end;
  Stream.Write(Enabled,1);
 end;
end;
procedure TFormation.Load(Stream:TStream);
var Value:Boolean;
begin
 if Stream<>nil then begin
  Stream.Read(Value01C,4);
  Stream.Read(Value020,4);
  Stream.Read(Value014,4);
  Stream.Read(Value,1);if Value then Rotation:=Rotation+[axisX]else Rotation:=Rotation-[axisX];
  Stream.Read(Value,1);if Value then Rotation:=Rotation+[axisY]else Rotation:=Rotation-[axisY];
  Stream.Read(Value,1);if Value then Rotation:=Rotation+[axisZ]else Rotation:=Rotation-[axisZ];
  Stream.Read(Value,1);if Value then Translation:=Translation+[axisX]else Translation:=Translation-[axisX];
  Stream.Read(Value,1);if Value then Translation:=Translation+[axisY]else Translation:=Translation-[axisY];
  Stream.Read(Value,1);if Value then Translation:=Translation+[axisZ]else Translation:=Translation-[axisZ];
  Stream.Read(Value,1);if Value then Scale:=Scale+[axisX]else Scale:=Scale-[axisX];
  Stream.Read(Value,1);if Value then Scale:=Scale+[axisY]else Scale:=Scale-[axisY];
  Stream.Read(Value027,1);
  Stream.Read(Value028,1);
  Stream.Read(Value029,1);
 end;
end;
procedure TFormation.Save(Stream:TStream);
var Value:Boolean;
begin
 if Stream<>nil then begin
  Stream.Write(Value01C,4);
  Stream.Write(Value020,4);
  Stream.Write(Value014,4);
  Value:=axisX in Rotation;Stream.Write(Value,1);
  Value:=axisY in Rotation;Stream.Write(Value,1);
  Value:=axisZ in Rotation;Stream.Write(Value,1);
  Value:=axisX in Translation;Stream.Write(Value,1);
  Value:=axisY in Translation;Stream.Write(Value,1);
  Value:=axisZ in Translation;Stream.Write(Value,1);
  Value:=axisX in Scale;Stream.Write(Value,1);
  Value:=axisY in Scale;Stream.Write(Value,1);
  Stream.Write(Value027,1);
  Stream.Write(Value028,1);
  Stream.Write(Value029,1);
 end;
end;
end.

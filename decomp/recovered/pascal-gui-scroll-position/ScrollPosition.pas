unit ScrollPosition;
interface

type
 { Borrowed native GUI prefix. Never construct, copy or free through this view. }
 TScrollBarView=class
 private
  Pad004:array[0..$A3]of Byte;
 public
  Width:Integer;                         { +$A8 }
  Height:Integer;                        { +$AC }
 private
  Pad0B0:array[0..$1C3]of Byte;
 public
  Position:Single;                       { +$274 }
 private
  Pad278:array[0..$17]of Byte;
 public
  Horizontal:Boolean;                   { +$290 }
  function GetPosition:Single;
  procedure SetPosition(Value:Single);
 end;

implementation

function TScrollBarView.GetPosition:Single;
begin
 if Horizontal then begin
  if Width>0 then Result:=Position/Width else Result:=0;
 end else begin
  if Height>0 then Result:=Position/Height else Result:=0;
 end;
end;

procedure TScrollBarView.SetPosition(Value:Single);
begin
 if Horizontal then begin
  Position:=Width*Value;
  if Position<0 then Position:=0
  else if Position>Width then Position:=Width;
 end else begin
  Position:=Height*Value;
  if Position<0 then Position:=0
  else if Position>Height then Position:=Height;
 end;
end;
end.

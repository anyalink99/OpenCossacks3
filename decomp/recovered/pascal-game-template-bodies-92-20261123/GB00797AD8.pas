// symbol=GB00797AD8.sub_00797AD8 keep=@Outer
unit GB00797AD8;
interface
type
  TVec = record X, Y, Z: Single; end;
  TItem = class(TObject)
    Pad0: array[0..$70-4-1] of Byte;
    F70: TVec;
  end;
  TList = class(TObject)
    function dep_0079AF6C: Integer;
    function dep_0079AF38(I: Integer): TItem;
  end;
  TObj = class(TObject)
    Pad0: array[0..$34-4-1] of Byte;
    F34: TList;
  end;
function dep_004A29D0(const A, B: TVec): Single;
procedure Outer;
implementation
function TList.dep_0079AF6C: Integer; begin Result := 0; end;
function TList.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
function dep_004A29D0(const A, B: TVec): Single; begin Result := 0; end;
procedure Outer;
var O: TObj; Lim: Single;
  procedure sub_00797AD8(A: Integer; R: PSingle);
  var RA: Pointer absolute R; I: Integer; D: Single;
  begin
    R^ := 360;
    for I := 0 to O.F34.dep_0079AF6C - 1 do
      if I <> A then
      begin
        D := dep_004A29D0(O.F34.dep_0079AF38(A).F70, O.F34.dep_0079AF38(I).F70);
        if D < R^ then
        begin
          R^ := D;
          if R^ < Lim then Exit;
        end;
      end;
  end;
begin
  sub_00797AD8(0, nil);
end;
end.

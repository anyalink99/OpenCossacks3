unit GB00864C34;
//va=864C34
//size=53
//sym=sub_00864C34
//keep=@sub_00864C34
interface
type
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
end;
TB = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: TB;
end;
function dep_00705944: TG;
procedure sub_00864C34(A: TA; B: TB; C: Integer);
implementation
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2; begin end;
function dep_00705944: TG; begin Result := nil; end;
procedure sub_00864C34(A: TA; B: TB; C: Integer);
var S: Integer; O: TB;
begin
  A := A;
  S := B.F10;
  B.F10 := C;
  O := dep_00705944.F50;
  dep_00705944.F50 := B;
  A.V2;
  dep_00705944.F50 := O;
  B.F10 := S;
end;
end.

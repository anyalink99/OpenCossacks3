unit GB008C1E28;
interface
type
TV = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure M(A: Integer); virtual;
end;
T2 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
  Pad1: array[0..$20-$19-1] of Byte;
  F20: TV;
end;
T1 = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: Integer;
  function dep_00705CA0: T2;
  function dep_00705C50: Integer;
end;
TX = class(TObject)
  procedure dep_008C17C4(A: Integer);
  procedure sub_008C1E28(Sender: TObject);
end;
function dep_00705944: T1;
implementation
procedure TV.V0; begin end;
procedure TV.V1; begin end;
procedure TV.V2; begin end;
procedure TV.V3; begin end;
procedure TV.V4; begin end;
procedure TV.V5; begin end;
procedure TV.V6; begin end;
procedure TV.V7; begin end;
procedure TV.V8; begin end;
procedure TV.V9; begin end;
procedure TV.V10; begin end;
procedure TV.M(A: Integer); begin end;
function T1.dep_00705CA0: T2; begin Result := nil; end;
function T1.dep_00705C50: Integer; begin Result := 0; end;
procedure TX.dep_008C17C4(A: Integer); begin end;
function dep_00705944: T1; begin Result := nil; end;
procedure TX.sub_008C1E28(Sender: TObject);
var B: Byte;
begin
  B := dep_00705944.dep_00705CA0.F18;
  dep_00705944.dep_00705CA0.F20.M(dep_00705944.F90);
  dep_00705944.dep_00705CA0.F18 := B;
  dep_008C17C4(dep_00705944.dep_00705C50);
end;
end.

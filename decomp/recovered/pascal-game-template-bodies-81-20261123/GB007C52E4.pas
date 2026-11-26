unit GB007C52E4;
{$G+}
interface
uses GC007C52E4;
type
TY = class(TObject)
  function dep_00573A00: TObject;
  function dep_00573AD8(A, B, C, D, E, F, G: Single): TObject;
end;
TX = class(TObject)
  function dep_00572DF0(B: Integer): TX;
  function dep_00572B04(A: TY): TY;
end;
TS = class(TObject) public
  FPad: array[0..$A3] of Byte; FA8: Integer;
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
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  function V6C(C: TClass): TS; virtual;
  procedure dep_007C76B8(O: TObject);
  procedure dep_007C6E28(O: TObject; P: Integer);
  function sub_007C52E4(A: TY; B: Integer): TS;
end;
var dep_007C3160: TClass; dep_008FC308: Integer;
function dep_00710068(O: TObject): TX;
implementation
function TY.dep_00573A00: TObject; begin Result := nil; end;
function TY.dep_00573AD8(A, B, C, D, E, F, G: Single): TObject; begin Result := nil; end;
function TX.dep_00572DF0(B: Integer): TX; begin Result := nil; end;
function TX.dep_00572B04(A: TY): TY; begin Result := nil; end;
procedure TS.V0; begin end;
procedure TS.V1; begin end;
procedure TS.V2; begin end;
procedure TS.V3; begin end;
procedure TS.V4; begin end;
procedure TS.V5; begin end;
procedure TS.V6; begin end;
procedure TS.V7; begin end;
procedure TS.V8; begin end;
procedure TS.V9; begin end;
procedure TS.V10; begin end;
procedure TS.V11; begin end;
procedure TS.V12; begin end;
procedure TS.V13; begin end;
procedure TS.V14; begin end;
procedure TS.V15; begin end;
procedure TS.V16; begin end;
procedure TS.V17; begin end;
procedure TS.V18; begin end;
procedure TS.V19; begin end;
procedure TS.V20; begin end;
procedure TS.V21; begin end;
procedure TS.V22; begin end;
procedure TS.V23; begin end;
procedure TS.V24; begin end;
procedure TS.V25; begin end;
procedure TS.V26; begin end;
function TS.V6C(C: TClass): TS; begin Result := nil; end;
procedure TS.dep_007C76B8(O: TObject); begin end;
procedure TS.dep_007C6E28(O: TObject; P: Integer); begin end;
function dep_00710068(O: TObject): TX; begin Result := nil; end;
function TS.sub_007C52E4(A: TY; B: Integer): TS;
var X: TX;
begin
  X := dep_00710068(dep_008FA508).dep_00572DF0(B);
  if X <> nil then begin
    A := X.dep_00572B04(A);
    if A <> nil then begin
      Result := V6C(dep_007C3160);
      Result.dep_007C76B8(A.dep_00573A00);
      Result.FA8 := FA8;
      Result.dep_007C6E28(A.dep_00573AD8(0, 0, 0, 0, 0, 0, 0), dep_008FC308);
    end;
  end;
end;
end.

unit GB004F5354;
interface
type
PPointer = ^Pointer;
TTri = record A, B, C: Integer; end;
PTri = ^TTri;
TTriArr = array[0..1000000] of TTri;
PTriArr = ^TTriArr;
TIntArr = array[0..1000000] of Integer;
PIntArr = ^TIntArr;
TMesh = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad: array[0..$24-$C-1] of Byte;
  F24: Pointer;
end;
TPrim = class(TObject)
  Pad: array[0..$1C-4-1] of Byte;
  F1C: TMesh;
  F20: Byte;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual; procedure V5; virtual; procedure V6; virtual; procedure V7; virtual;
  procedure V8; virtual; procedure V9; virtual; procedure V10; virtual; procedure V11; virtual;
  procedure V12; virtual; procedure V13; virtual; procedure V14; virtual; procedure V15; virtual;
  procedure V16; virtual; procedure V17; virtual; procedure V18; virtual;
  function V19: Integer; virtual;
end;
TList40 = class(TObject)
  Pad: array[0..$C-4-1] of Byte;
  FC: Integer;
  function dep_00509074(I: Integer): TPrim;
end;
T24 = class(TObject)
  Pad: array[0..$40-4-1] of Byte;
  F40: TList40;
end;
TX = class(TObject)
  Pad: array[0..$24-4-1] of Byte;
  F24: T24;
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual;
  procedure V4; virtual;
  procedure dep_004C61D8(A, B, C: Integer);
end;
TSR = record P: TX; end;
procedure sub_004F5354(S: TSR);
implementation
procedure TPrim.V0; begin end; procedure TPrim.V1; begin end; procedure TPrim.V2; begin end; procedure TPrim.V3; begin end;
procedure TPrim.V4; begin end; procedure TPrim.V5; begin end; procedure TPrim.V6; begin end; procedure TPrim.V7; begin end;
procedure TPrim.V8; begin end; procedure TPrim.V9; begin end; procedure TPrim.V10; begin end; procedure TPrim.V11; begin end;
procedure TPrim.V12; begin end; procedure TPrim.V13; begin end; procedure TPrim.V14; begin end; procedure TPrim.V15; begin end;
procedure TPrim.V16; begin end; procedure TPrim.V17; begin end; procedure TPrim.V18; begin end;
function TPrim.V19: Integer; begin Result := 0; end;
function TList40.dep_00509074(I: Integer): TPrim; begin Result := nil; end;
procedure TX.V0; begin end; procedure TX.V1; begin end; procedure TX.V2; begin end; procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.dep_004C61D8(A, B, C: Integer); begin end;
procedure sub_004F5354(S: TSR);
var I, J, J2: Integer; P: TPrim; T: PIntArr;
begin
  S.P.V4;
  for I := 0 to S.P.F24.F40.FC - 1 do
  begin
    P := S.P.F24.F40.dep_00509074(I);
    case P.F20 of
      0, 2:
        for J := 0 to P.V19 - 1 do
        begin
          T := @PTriArr(P.F1C.F24)^[J];
          S.P.dep_004C61D8(T^[0], T^[1], T^[2]);
        end;
      1:
        for J2 := 0 to P.F1C.F8 - 3 do
        begin
          T := @PIntArr(P.F1C.F24)^[J2];
          if not Odd(J2) then
            S.P.dep_004C61D8(T^[0], T^[1], T^[2])
          else
            S.P.dep_004C61D8(T^[2], T^[1], T^[0]);
        end;
      3:
        begin
          T := PIntArr(P.F1C.F24);
          for J := 2 to P.F1C.F8 - 1 do
            S.P.dep_004C61D8(T^[0], T^[J - 1], T^[J]);
        end;
    end;
  end;
end;
end.
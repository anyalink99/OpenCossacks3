unit GB004D0714;
interface
type
TRec4 = record
  A: array[0..3] of Integer;
end;
PRec4 = ^TRec4;
TN = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure v18; virtual; abstract;
  procedure v19; virtual; abstract;
  procedure v20; virtual; abstract;
  procedure v21; virtual; abstract;
  procedure v22; virtual; abstract;
  procedure v23; virtual; abstract;
  procedure v24; virtual; abstract;
  function V64(A, B: Integer; var H: TRec4; C: Integer): Boolean; virtual; abstract;
end;
procedure Outer(R1, R2, R3: Integer; PC, P8: PRec4);
implementation
function dep_004C9D90(N: TN): Integer; begin Result := 0; end;
function dep_004C9D70(N: TN; I: Integer): TN; begin Result := nil; end;
function dep_004A396C(A: Integer; var H: TRec4): Single; begin Result := 0; end;
procedure Outer(R1, R2, R3: Integer; PC, P8: PRec4);
var Hit: TRec4; A, B, C: Integer; Best: Single; BestNode: TN; Rec2: TRec4;
  function sub_004D0714(Node: TN): Integer;
  var I: Integer; N: TN; D: Single;
  begin
    Result := 0;
    for I := 0 to dep_004C9D90(Node) - 1 do
    begin
      N := dep_004C9D70(Node, I);
      if N.F64 then
      begin
        if N.V64(A, B, Hit, C) then
        begin
          D := dep_004A396C(A, Hit);
          if D < Best then
          begin
            BestNode := N;
            Best := D;
            if PC <> nil then PC^ := Hit;
            if P8 <> nil then P8^ := Rec2;
          end;
        end;
        sub_004D0714(N);
      end;
    end;
  end;
begin
  A := R1; B := R2; C := R3; Best := 0; BestNode := nil;
  Rec2 := Hit;
  sub_004D0714(nil);
end;
end.

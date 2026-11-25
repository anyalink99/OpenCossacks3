unit GB008028EC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TMatrix = array[0..3] of TVec4;
TObj = class;
T5C = class(TObject)
  Pad0: array[0..$4C-$4-1] of Byte;
  F4C: TObj;
end;
TObj = class(TObject)
  Pad0: array[0..$5C-$4-1] of Byte;
  F5C: T5C;
  function dep_004CA3B8: TVec4;
  function dep_004CA360: TVec4;
  function dep_004CA428: TVec4;
end;
TC007C3160 = class(TObj)
  function dep_007D0210: TMatrix;
end;
TA8 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: Integer;
end;
{$A1}
TX = class(TObject)
  Pad0: array[0..$A8-$4-1] of Byte;
  FA8: TA8;
  Pad1: array[0..$DBA4-$AC-1] of Byte;
  FDBA4: TVec3;
  Pad2: array[0..$DBD8-$DBB0-1] of Byte;
  FDBD8: TVec3;
  FDBE4: TVec3;
  Pad3: array[0..$DBF4-$DBF0-1] of Byte;
  FDBF4: Byte;
  Pad4: array[0..$DBFC-$DBF5-1] of Byte;
  FDBFC: Boolean;
  Pad5: array[0..$DC00-$DBFD-1] of Byte;
  FDC00: Boolean;
  Pad6: array[0..$DC14-$DC01-1] of Byte;
  FDC14: Boolean;
  function dep_00802B9C(const A, B: TVec3; X, Y: Single): Boolean;
  procedure sub_008028EC(Obj: TObj; S1, S2, S3: Single);
end;
{$A8}
function dep_004A34A0(const R: TVec4): TVec4;
function dep_004A215C(const A: TVec4): TVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A2A60(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
procedure dep_004A36AC(const A: TVec3; var R: TVec3; S: Single);
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A5904(const A, B, C: TVec3): Boolean;
implementation
function TObj.dep_004CA3B8: TVec4; begin end;
function TObj.dep_004CA360: TVec4; begin end;
function TObj.dep_004CA428: TVec4; begin end;
function TC007C3160.dep_007D0210: TMatrix; begin end;
function TX.dep_00802B9C(const A, B: TVec3; X, Y: Single): Boolean; begin end;
function dep_004A34A0(const R: TVec4): TVec4; begin end;
function dep_004A215C(const A: TVec4): TVec3; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
procedure dep_004A36AC(const A: TVec3; var R: TVec3; S: Single); begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A5904(const A, B, C: TVec3): Boolean; begin end;
procedure TX.sub_008028EC(Obj: TObj; S1, S2, S3: Single);
var V: TVec3; M: TMatrix; B, A, C: TVec4; D, E, F, G: TVec3;
begin
  if FDC00 then
  begin
    if FA8.F1C > 0 then dep_00802B9C(FDBD8, FDBE4, S2, S3)
    else
    begin
      FDBFC := False;
      FDC00 := False;
    end;
  end
  else
  begin
    if FDC14 and (Obj is TC007C3160) then
    begin
      M := TC007C3160(Obj).dep_007D0210;
      A := dep_004A34A0(M[1]);
      B := dep_004A34A0(M[2]);
      C := M[3];
    end
    else
    begin
      A := Obj.dep_004CA3B8;
      B := Obj.dep_004CA360;
      C := Obj.dep_004CA428;
    end;
    case FDBF4 of
      0: V := dep_004A215C(A);
      1: V := dep_004A215C(B);
      2:
        begin
          if Obj.F5C <> nil then Obj := Obj.F5C.F4C else Obj := nil;
          if Obj <> nil then
          begin
            E := dep_004A2504(FDBA4, dep_004A215C(C));
            V := dep_004A2A60(dep_004A215C(dep_004A257C(Obj.dep_004CA428, C)), E);
            dep_004A328C(V);
          end;
        end;
    end;
    D := dep_004A215C(C);
    dep_004A36AC(V, V, S1);
    F := dep_004A2504(D, V);
    G := dep_004A2338(D, V);
    if not dep_004A5904(F, FDBA4, dep_004A2504(D, FDBA4)) then F := FDBD8;
    if not dep_004A5904(G, FDBA4, dep_004A2504(D, FDBA4)) then G := FDBE4;
    if dep_00802B9C(F, G, S2, S3) then FDBA4 := D;
  end;
end;
end.

unit GB004ECBD8;
interface
uses GC004ECBD8;
type

TMatrix = array[0..3] of TV4;
PMatrix = ^TMatrix;
TImg = class(TObject)
  procedure I0; virtual; abstract;
  procedure I1; virtual; abstract;
  procedure I2; virtual; abstract;
  procedure I3; virtual; abstract;
  procedure I4; virtual; abstract;
  procedure I5; virtual; abstract;
  procedure I6; virtual; abstract;
  procedure I7; virtual; abstract;
  procedure I8; virtual; abstract;
  procedure I9; virtual; abstract;
  procedure I10; virtual; abstract;
  procedure I11; virtual; abstract;
  class function V12: Cardinal; virtual; abstract;
end;
TLib = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Boolean;
  Pad1: array[0..$28-$25-1] of Byte;
  F28: TMatrix;
end;
TLt = class(TObject)
  function dep_004CA134: TMatrix;
end;
TLL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TLt;
end;
TScn = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TLL;
end;
TSt = class(TObject)
  procedure dep_0088F8A8(U: Integer; T: Cardinal; H: Cardinal);
end;
TRCI = record
  F0: TScn;
  Pad0: array[0..$18-5] of Byte;
  F18: TV4;
  F28: TV4;
  F38: PMatrix;
  Pad1: array[0..$64-$3C-1] of Byte;
  F64: TSt;
end;
TCol = class(TObject)
  function dep_004E9BEC: Pointer;
end;
TPO = procedure of object;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  Pad1: array[0..$23-$1D-1] of Byte;
  F23: Boolean;
  F24: TImg;
  Pad2: array[0..$34-$28-1] of Byte;
  F34: Byte;
  Pad3: array[0..$88-$35-1] of Byte;
  F88: TPO;
  F90: Boolean;
  Pad4: array[0..$94-$91-1] of Byte;
  F94: TMatrix;
  FD4: TCol;
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  function V5: Cardinal; virtual; abstract;
  procedure dep_004EC3F0(var R: TRCI; N: Integer);
  procedure sub_004ECBD8(N: Integer; var P3: TRCI; LibMat: TLib);
end;
const
  dep_008F5AB0: array[0..3] of Cardinal = ($2101, $2100, $BE2, $1E01);
procedure dep_004AFB8C(C: Cardinal); stdcall;
procedure dep_004AFD74(C: Cardinal); stdcall;
procedure dep_004AFD54(P: Pointer); stdcall;
procedure dep_004AFD7C(P: Pointer); stdcall;
procedure dep_004AFE44(A, B: Cardinal; C: Integer); stdcall;
procedure dep_004AFE3C(A, B: Cardinal; P: Pointer); stdcall;
procedure dep_004A4FE8(var M: TMatrix);
procedure dep_004A5048(var M: TMatrix);
function dep_004A2A94(const A, B: TV4): TV4;
function dep_004A357C(const A: TV4): TV4;
implementation
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
procedure dep_004AFD74(C: Cardinal); stdcall; begin end;
procedure dep_004AFD54(P: Pointer); stdcall; begin end;
procedure dep_004AFD7C(P: Pointer); stdcall; begin end;
procedure dep_004AFE44(A, B: Cardinal; C: Integer); stdcall; begin end;
procedure dep_004AFE3C(A, B: Cardinal; P: Pointer); stdcall; begin end;
procedure dep_004A4FE8(var M: TMatrix); begin end;
procedure dep_004A5048(var M: TMatrix); begin end;
function dep_004A2A94(const A, B: TV4): TV4; begin end;
function dep_004A357C(const A: TV4): TV4; begin end;
function TLt.dep_004CA134: TMatrix; begin end;
function TLL.dep_0089DF30(I: Integer): TLt; begin Result := nil; end;
procedure TSt.dep_0088F8A8(U: Integer; T: Cardinal; H: Cardinal); begin end;
function TCol.dep_004E9BEC: Pointer; begin Result := nil; end;
procedure TX.dep_004EC3F0(var R: TRCI; N: Integer); begin end;
procedure TX.sub_004ECBD8(N: Integer; var P3: TRCI; LibMat: TLib);
var
  L4: TLL;
  M: TMatrix;
begin
  if not F23 then
  begin
    dep_00902170($84C0 + N - 1);
    if F24.V12 = $DE1 then
    begin
      dep_004AFB8C(F24.V12);
      P3.F64.dep_0088F8A8(N - 1, F24.V12, V5);
      if Assigned(F88) then
      begin
        dep_004AFD74($1702);
        F88;
        dep_004AFD74($1700);
      end
      else if F90 then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@F94);
        dep_004AFD74($1700);
      end
      else if (LibMat <> nil) and not LibMat.F24 then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@LibMat.F28);
        dep_004AFD74($1700);
      end;
    end
    else if F24.V12 = $84F5 then
    begin
      dep_004AFB8C(F24.V12);
      P3.F64.dep_0088F8A8(N - 1, F24.V12, V5);
      if Assigned(F88) then
      begin
        dep_004AFD74($1702);
        F88;
        dep_004AFD74($1700);
      end
      else if F90 then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@F94);
        dep_004AFD74($1700);
      end
      else if (LibMat <> nil) and not LibMat.F24 then
      begin
        dep_004AFD74($1702);
        dep_004AFD54(@LibMat.F28);
        dep_004AFD74($1700);
      end;
    end
    else
    begin
      if dep_00901B51 then
      begin
      dep_004AFB8C(F24.V12);
      P3.F64.dep_0088F8A8(N - 1, F24.V12, V5);
      dep_004AFD74($1702);
      if Assigned(F88) then
        F88
      else if F90 then
        dep_004AFD54(@F94)
      else
        case F34 of
          4..5:
            begin
              M := P3.F38^;
              dep_004A4FE8(M);
      if dep_00901B64 then
        dep_009021F8(@M)
      else
      begin
        dep_004A5048(M);
        dep_004AFD54(@M);
      end;
            end;
          6:
            begin
              L4 := P3.F0.F44;
              if L4.FC > 0 then
              begin
                M := L4.dep_0089DF30(0).dep_004CA134;
                dep_004A4FE8(M);
      if dep_00901B64 then
        dep_009021F8(@M)
      else
      begin
        dep_004A5048(M);
        dep_004AFD54(@M);
      end;
      M := P3.F38^;
      dep_004A4FE8(M);
      dep_004A5048(M);
      dep_004AFD7C(@M);
              end;
            end;
          8:
            begin
              M[0] := dep_004A2A94(P3.F28, P3.F18);
              M[1] := dep_004A357C(P3.F18);
              M[2] := P3.F28;
              M[3] := dep_008F4B24;
      if dep_00901B64 then
        dep_009021F8(@M)
      else
      begin
        dep_004A5048(M);
        dep_004AFD54(@M);
      end;
      M := P3.F38^;
      dep_004A4FE8(M);
      dep_004A5048(M);
      dep_004AFD7C(@M);
            end;
        end;
      dep_004AFD74($1700);
      end;
    end;
    dep_004AFE44($2300, $2200, dep_008F5AB0[F1C]);
    dep_004AFE3C($2300, $2201, FD4.dep_004E9BEC);
    dep_004EC3F0(P3, N);
    dep_00902170($84C0);
  end;
end;
end.

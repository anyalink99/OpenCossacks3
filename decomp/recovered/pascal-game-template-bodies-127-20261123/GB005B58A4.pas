unit GB005B58A4;
interface
type
TF4 = class(TObject)
  procedure dep_005AD678(A: Integer; X, Y: Single);
  procedure dep_005AD260;
end;
TF8 = class(TF4)
  Pad0: array[0..$50-5] of Byte;
  F50: Double;
  Pad1: array[0..$60-$58-1] of Byte;
  F60: Double;
  Pad2: array[0..$78-$68-1] of Byte;
  F78: Double;
  Pad3: array[0..$90-$80-1] of Byte;
  F90: Integer;
end;
T10 = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: AnsiString;
  procedure dep_005B27CC(B: Boolean);
  procedure dep_005B2808(B: Boolean);
end;
TA = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
end;
TBb = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
end;
T7C = class(TObject)
  function dep_005B35D8(V: Integer): Integer;
  procedure dep_005B34BC(V: Integer);
end;
TCtx = class(TObject)
  procedure dep_005B4544(V: Integer);
  procedure dep_005B41B8(A, B, C: Integer);
  procedure dep_005B426C(A, B: Integer; C: T10);
  procedure dep_005B3D2C;
end;
TX = class(TObject)
  F4: TF4;
  F8: TF8;
  FC: Integer;
  F10: T10;
  Pad0: array[0..$1C-$14-1] of Byte;
  F1C: Byte;
  Pad1: array[0..$20-$1D-1] of Byte;
  F20: TA;
  F24: TBb;
  Pad2: array[0..$7C-$28-1] of Byte;
  F7C: T7C;
  F80: Integer;
  procedure V0; virtual;
  procedure V1(O: TObject); virtual;
  procedure V2; virtual;
  procedure V3(P: TObject); virtual;
  function dep_005B72C0: Boolean;
  function dep_005BAB34: Integer;
  function dep_005BAAE0(I: Integer): TObject;
  procedure dep_005BAB3C;
  procedure sub_005B58A4(P: TObject);
end;
function dep_008CE8D0(const S: AnsiString): AnsiString;
function dep_005B3D08: TCtx;
implementation
procedure TF4.dep_005AD678(A: Integer; X, Y: Single); begin end;
procedure TF4.dep_005AD260; begin end;
procedure T10.dep_005B27CC(B: Boolean); begin end;
procedure T10.dep_005B2808(B: Boolean); begin end;
procedure TA.V0; begin end;
procedure TA.V1; begin end;
procedure TA.V2; begin end;
procedure TBb.V0; begin end;
procedure TBb.V1; begin end;
procedure TBb.V2; begin end;
procedure TBb.V3; begin end;
procedure TX.V0; begin end;
procedure TX.V1(O: TObject); begin end;
procedure TX.V2; begin end;
procedure TX.V3(P: TObject); begin end;
function T7C.dep_005B35D8(V: Integer): Integer; begin Result := 0; end;
procedure T7C.dep_005B34BC(V: Integer); begin end;
procedure TCtx.dep_005B4544(V: Integer); begin end;
procedure TCtx.dep_005B41B8(A, B, C: Integer); begin end;
procedure TCtx.dep_005B426C(A, B: Integer; C: T10); begin end;
procedure TCtx.dep_005B3D2C; begin end;
function TX.dep_005B72C0: Boolean; begin Result := False; end;
function TX.dep_005BAB34: Integer; begin Result := 0; end;
function TX.dep_005BAAE0(I: Integer): TObject; begin Result := nil; end;
procedure TX.dep_005BAB3C; begin end;
function dep_008CE8D0(const S: AnsiString): AnsiString; begin Result := ''; end;
function dep_005B3D08: TCtx; begin Result := nil; end;
procedure TX.sub_005B58A4(P: TObject);
var Ctx: TCtx; Mode: Byte; I: Integer;
begin
  P := P;
  Mode := F1C;
  if Mode <> 0 then begin
    dep_008CE8D0('TXLan.Terminate');
    Ctx := nil;
    F1C := 0;
    try
      if not dep_005B72C0 then begin
        F8.F50 := 0;
        F8.F60 := 0;
        F8.F78 := 0;
        F4.dep_005AD678(2, 0, 0);
        F4.dep_005AD678(3, 0, 0);
        F4.dep_005AD678(0, 0, 0);
      end else begin
        F7C.dep_005B34BC(F7C.dep_005B35D8(F80));
      end;
      V3(P);
      Ctx := dep_005B3D08;
      for I := 0 to dep_005BAB34 - 1 do V1(dep_005BAAE0(I));
      if dep_005B72C0 then begin
        dep_005BAB3C;
        Ctx.dep_005B4544($1A0);
        Ctx.dep_005B41B8(F80, 0, F8.F90);
      end else begin
        case Mode of
          1: dep_005BAB3C;
          2, 3: begin
            dep_005BAB3C;
            if not dep_005B72C0 then begin
              Ctx.dep_005B4544(3);
              F10.F74 := '255.255.255.255';
              F10.dep_005B27CC(True);
              F10.dep_005B2808(True);
              Ctx.dep_005B426C(F24.F1C, 0, F10);
              F10.dep_005B2808(False);
            end;
          end;
        end;
        F80 := 0;
      end;
    finally
      Ctx.dep_005B3D2C;
      F1C := 0;
    end;
    F20.V2;
    F24.V3;
    if not dep_005B72C0 then begin
      F8.dep_005AD260;
      F4.dep_005AD260;
      F8.F50 := 0;
      F8.F60 := 0;
      F8.F78 := 0;
      F4.dep_005AD678(2, 0, 0);
      F4.dep_005AD678(3, 0, 0);
      F4.dep_005AD678(0, 0, 0);
    end;
  end;
end;
end.

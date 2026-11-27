unit GB0082CF18;
interface
type
TV3 = record X, Y, Z: Single; end;
TFCC = class(TObject) Pad: array[0..$10-5] of Byte; F10: TV3; Pad2: array[0..3] of Byte; F20: TV3;
  function dep_007D1CF8: Boolean;
  procedure dep_007D23CC(B: Boolean);
  procedure dep_007D23D8(const V: TV3); end;
TF198 = class(TObject) Pad: array[0..$10-5] of Byte; F10: Single; Pad2: array[0..$48-$14-1] of Byte; F48: TV3; end;
TU44 = class(TObject) function dep_00890D28: TV3; end;
TW = class(TObject) Pad: array[0..$44-5] of Byte; F44: TU44; Pad2: array[0..$CC-$48-1] of Byte; FCC: TFCC;
  Pad3: array[0..$198-$D0-1] of Byte; F198: TF198;
  function dep_007CC45C: TV3; end;
TX = class(TObject)
  F4: TW; Pad: array[0..7] of Byte; F10: Single; Pad2: array[0..7] of Byte; F1C, F20, F24: Single;
  Pad3: array[0..3] of Byte; F2C, F30: Single; Pad4: array[0..3] of Byte; F38: Integer;
  Pad5: array[0..$54-$3C-1] of Byte; F54, F60, F6C, F78: TV3; F84: Integer; F88: Single; F8C, F8D: Boolean;
  Pad6: array[0..1] of Byte; F90, F94, F98: TW; F9C, FA0: Integer; FA4, FA5: Boolean; Pad7: array[0..1] of Byte;
  FA8, FAC: TW; FB0: Boolean;
  procedure dep_0082BC98(W: TW);
  procedure sub_0082CF18;
end;
function dep_005103E0(const A, B: TV3): Single;
procedure dep_004A2504(const A, B: TV3; var R: TV3);
procedure dep_004A328C(var V: TV3);
procedure dep_004A359C(var V: TV3);
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A64E4(S: Single): Single;
function dep_004A29D0(const A, B: TV3): Single;
procedure dep_004A3B9C(var V: TV3; S: Single);
implementation
function TFCC.dep_007D1CF8: Boolean; begin Result := False; end;
procedure TFCC.dep_007D23CC(B: Boolean); begin end;
procedure TFCC.dep_007D23D8(const V: TV3); begin end;
function TU44.dep_00890D28: TV3; begin end;
function TW.dep_007CC45C: TV3; begin end;
procedure TX.dep_0082BC98(W: TW); begin end;
function dep_005103E0(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004A2504(const A, B: TV3; var R: TV3); begin end;
procedure dep_004A328C(var V: TV3); begin end;
procedure dep_004A359C(var V: TV3); begin end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A64E4(S: Single): Single; begin Result := 0; end;
function dep_004A29D0(const A, B: TV3): Single; begin Result := 0; end;
procedure dep_004A3B9C(var V: TV3; S: Single); begin end;
procedure TX.sub_0082CF18;
var V0, V1, V2: TV3; W, B: TW;
begin
  W := F4;
  if not FA5 then F8C := False;
  if not FA4 then F9C := 0;
  if FA0 = 0 then begin
    F90 := nil;
    F94 := nil;
  end;
  if W.FCC.dep_007D1CF8 and (FA0 > 0) and (dep_005103E0(W.F44.dep_00890D28, F60) < F2C) and
    (Cos(dep_004A64E4(F20)) < dep_004A29D0(W.dep_007CC45C, F6C)) then
    Inc(F84)
  else
    F84 := 0;
  if F84 > F38 then begin
    if FA8 = nil then begin
      if F90 <> nil then begin
        dep_004A2504(W.FCC.F20, W.F44.dep_00890D28, V1);
        V1.Y := 0;
        dep_004A328C(V1);
        if not F90.FCC.dep_007D1CF8 then
          dep_004A2504(F90.F44.dep_00890D28, W.F44.dep_00890D28, V2)
        else
          V2 := F90.F198.F48;
        V2.Y := 0;
        dep_004A328C(V2);
        if Cos(dep_004A64E4(F24)) < dep_004A29D0(V1, V2) then begin
          W.FCC.dep_007D23CC(False);
          FB0 := False;
          dep_0082BC98(F90);
        end;
        F84 := 0;
      end;
    end else begin
      if FA8 <> F94 then begin
        F94 := F90;
        F90 := FA8;
      end else
        F90 := FAC;
      V0 := F90.F44.dep_00890D28;
      B := FA8;
      if (B <> nil) and (FAC <> nil) then begin
        dep_004A2504(B.F44.dep_00890D28, FAC.F44.dep_00890D28, V1);
        V1.Y := 0;
        if F90 = FAC then dep_004A359C(V1);
        dep_004A328C(V1);
        V1 := dep_004A368C(V1, F10 + F90.F198.F10);
        W.FCC.dep_007D23D8(dep_004A2338(V0, V1));
        dep_004A2504(W.FCC.F10, W.F44.dep_00890D28, V0);
        dep_004A3B9C(V0, dep_004A64E4(F88));
        W.FCC.dep_007D23D8(dep_004A2338(W.F44.dep_00890D28, V0));
        W.FCC.dep_007D23CC(True);
        F98 := F90;
        if dep_005103E0(F78, W.FCC.F10) < F30 then begin
          dep_004A2504(W.FCC.F10, W.F44.dep_00890D28, V0);
          F88 := F88 + F1C;
          dep_004A3B9C(V0, dep_004A64E4(F1C));
          W.FCC.dep_007D23D8(dep_004A2338(W.F44.dep_00890D28, V0));
        end else
          F88 := 0;
        F78 := W.FCC.F10;
        F84 := 0;
      end;
    end;
  end;
  F60 := F54;
  F54 := W.F44.dep_00890D28;
  F6C := W.dep_007CC45C;
  F8D := False;
end;
end.

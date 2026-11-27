unit GB005DB610;
interface
uses GC005DB610;
type
TRec = record
  Pad: array[0..$3B] of Byte;
  F3C, F40: Integer;
end;
TV4 = record X, Y, Z, W: Single; end;
TV = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38(B: Boolean); virtual;
  procedure V3C; virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  procedure V54; virtual;
  procedure V58; virtual;
  procedure V5C; virtual;
  procedure V60; virtual;
  procedure V64; virtual;
  procedure V68; virtual;
  procedure V6C; virtual;
  procedure V70; virtual;
  procedure V74; virtual;
  procedure V78; virtual;
  procedure V7C; virtual;
  procedure V80; virtual;
  procedure V84; virtual;
  procedure V88; virtual;
  procedure V8C; virtual;
  procedure V90; virtual;
  procedure V94; virtual;
  procedure V98(const P: TRec; B: Boolean; C: Boolean); virtual;
  procedure V9C(A, B: Integer; const P: TRec); virtual;
end;
TTim = class(TObject)
  procedure dep_005BB6A8;
  function dep_005BB6D4: Double;
end;
TB4D = class(TObject)
  Pad0: array[0..$9F] of Byte;
  FA4: Single;
end;
TB4C = class(TObject)
  Pad0: array[0..$177] of Byte;
  F17C: TB4D;
end;
TB4 = class(TObject)
  Pad0: array[0..$C7] of Byte;
  FCC: TB4C;
end;
TQ = class(TObject)
  function dep_004CA428: TV4;
  function dep_004CA3B8: TV4;
end;
TQ2 = class(TObject)
  Pad0: array[0..$B7] of Byte;
  FBC: Boolean;
end;
TA8 = class(TObject)
  function dep_00589840: TV4;
  function dep_0058A6F0: Single;
end;
TB8C4 = class(TObject)
  function dep_00592AA4: TQ;
  function dep_00592A6C: TQ2;
end;
TB8C8 = class(TObject)
  procedure dep_00596CCC(const P: TRec; B: Boolean; C: Boolean);
end;
TB8 = class(TObject)
  Pad0: array[0..$A3] of Byte;
  FA8: TA8;
  Pad1: array[0..$17] of Byte;
  FC4: TB8C4;
  FC8: TB8C8;
  Pad2: array[0..$2F] of Byte;
  FFC: Single;
  procedure dep_0059DD34(const P: TRec);
end;
T11C = class(TObject)
  Pad0: array[0..$AF] of Byte;
  FB4: TQ;
  Pad1: array[0..$2AB] of Byte;
  F364: Boolean;
  Pad2: array[0..$6] of Byte;
  F36C: Single;
  Pad3: array[0..$F] of Byte;
  F380: Single;
  Pad4: array[0..$F] of Byte;
  F394: Single;
end;
TBC = class(TObject)
  Pad0: array[0..$FF] of Byte;
  F104: Integer;
  F108: Integer;
  Pad1: array[0..$F] of Byte;
  F11C: T11C;
end;
TE0 = class(TObject)
  procedure dep_004E9A90(const A: TV4);
end;
TE4 = class(TObject)
  Pad0: array[0..$17] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TE8 = class(TObject)
  procedure dep_00890CD0(const A: TV4);
end;
T190 = class(TObject)
  procedure dep_0085B8CC(A: Boolean; B: Boolean; C: Integer; D: Integer; E: Boolean; F: Boolean);
end;
TC4 = class(TObject)
  Pad0: array[0..$9B] of Byte;
  FA0: Boolean;
  Pad1: array[0..$3E] of Byte;
  FE0: TE0;
  FE4: TE4;
  FE8: TE8;
  FEC: TE8;
  Pad2: array[0..$9F] of Byte;
  F190: T190;
  Pad3: array[0..$13] of Byte;
  F1A8: Single;
  procedure dep_0081B924(X: Integer);
  procedure dep_0081B940(X: Integer);
  procedure dep_0081B964(S: Single);
end;
TC8 = class(TObject)
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
  procedure dep_0051111C(const P: TRec);
end;
TCC = class(TV)
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
  Pad1: array[0..$60] of Byte;
  FC6: Boolean;
end;
T13C = class(TV)
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
  Pad1: array[0..$3A] of Byte;
  FA0: Integer;
  FA4: Integer;
  Pad2: array[0..$1E3] of Byte;
  F28C: Boolean;
end;
T68 = class(TObject)
  procedure dep_005D60D4(A, B, C: Single);
  procedure dep_005D6050(B: Boolean; S: Single);
end;
T148 = class(TObject)
  Pad0: array[0..$63] of Byte;
  F68: T68;
  function dep_005D316C: Boolean;
  procedure dep_005D3140(B: Boolean);
  function dep_005D31EC: Boolean;
  procedure dep_005D31C0(B: Boolean);
  function dep_005D323C: Boolean;
  procedure dep_005D3210(B: Boolean);
  procedure dep_005D1C60(const P: TRec; X: TObject);
  procedure dep_005D1B2C;
  function dep_005D3190: Integer;
  function dep_005D31A8: Integer;
  function dep_005D3124: Boolean;
  procedure dep_005D1DF0(const P: TRec);
  procedure dep_005D1FA4(const P: TRec);
  procedure dep_005D2234(const P: TRec);
end;
TXRenderTree = class(TV)
  Pad0: array[0..$AF] of Byte;
  FB4: TB4;
  FB8: TB8;
  FBC: TBC;
  Pad1: array[0..$3] of Byte;
  FC4: TC4;
  FC8: TC8;
  FCC: TCC;
  FD0: Boolean;
  Pad2: array[0..$1] of Byte;
  FD3: Boolean;
  Pad3: array[0..$53] of Byte;
  F128: TTim;
  Pad4: array[0..$F] of Byte;
  F13C: T13C;
  Pad5: array[0..$7] of Byte;
  F148: T148;
  F14C: Boolean;
  F14D: Byte;
  Pad6: array[0..$5] of Byte;
  F154: Boolean;
  F155: Boolean;
  Pad7: array[0..$1] of Byte;
  F158: TV;
  Pad8: array[0..$3] of Byte;
  F160: Boolean;
  F161: Boolean;
  F162: Boolean;
  function dep_004C9D90: Integer;
  procedure dep_005DC27C(const P: TRec);
  procedure dep_005DB3FC(const P: TRec);
  procedure sub_005DB610(const P: TRec; B: Boolean; C: Boolean);
end;
function dep_004B004C: Byte;
implementation
function dep_004B004C: Byte; begin end;
procedure TV.V00; begin end;
procedure TV.V04; begin end;
procedure TV.V08; begin end;
procedure TV.V0C; begin end;
procedure TV.V10; begin end;
procedure TV.V14; begin end;
procedure TV.V18; begin end;
procedure TV.V1C; begin end;
procedure TV.V20; begin end;
procedure TV.V24; begin end;
procedure TV.V28; begin end;
procedure TV.V2C; begin end;
procedure TV.V30; begin end;
procedure TV.V34; begin end;
procedure TV.V38(B: Boolean); begin end;
procedure TV.V3C; begin end;
procedure TV.V40; begin end;
procedure TV.V44; begin end;
procedure TV.V48; begin end;
procedure TV.V4C; begin end;
procedure TV.V50; begin end;
procedure TV.V54; begin end;
procedure TV.V58; begin end;
procedure TV.V5C; begin end;
procedure TV.V60; begin end;
procedure TV.V64; begin end;
procedure TV.V68; begin end;
procedure TV.V6C; begin end;
procedure TV.V70; begin end;
procedure TV.V74; begin end;
procedure TV.V78; begin end;
procedure TV.V7C; begin end;
procedure TV.V80; begin end;
procedure TV.V84; begin end;
procedure TV.V88; begin end;
procedure TV.V8C; begin end;
procedure TV.V90; begin end;
procedure TV.V94; begin end;
procedure TV.V98(const P: TRec; B: Boolean; C: Boolean); begin end;
procedure TV.V9C(A, B: Integer; const P: TRec); begin end;
procedure TTim.dep_005BB6A8; begin end;
function TTim.dep_005BB6D4: Double; begin end;
function TQ.dep_004CA428: TV4; begin end;
function TQ.dep_004CA3B8: TV4; begin end;
function TA8.dep_00589840: TV4; begin end;
function TA8.dep_0058A6F0: Single; begin end;
function TB8C4.dep_00592AA4: TQ; begin end;
function TB8C4.dep_00592A6C: TQ2; begin end;
procedure TB8C8.dep_00596CCC(const P: TRec; B: Boolean; C: Boolean); begin end;
procedure TB8.dep_0059DD34(const P: TRec); begin end;
procedure TE0.dep_004E9A90(const A: TV4); begin end;
procedure TE8.dep_00890CD0(const A: TV4); begin end;
procedure T190.dep_0085B8CC(A: Boolean; B: Boolean; C: Integer; D: Integer; E: Boolean; F: Boolean); begin end;
procedure TC4.dep_0081B924(X: Integer); begin end;
procedure TC4.dep_0081B940(X: Integer); begin end;
procedure TC4.dep_0081B964(S: Single); begin end;
procedure TC8.dep_0051111C(const P: TRec); begin end;
procedure T68.dep_005D60D4(A, B, C: Single); begin end;
procedure T68.dep_005D6050(B: Boolean; S: Single); begin end;
function T148.dep_005D316C: Boolean; begin end;
procedure T148.dep_005D3140(B: Boolean); begin end;
function T148.dep_005D31EC: Boolean; begin end;
procedure T148.dep_005D31C0(B: Boolean); begin end;
function T148.dep_005D323C: Boolean; begin end;
procedure T148.dep_005D3210(B: Boolean); begin end;
procedure T148.dep_005D1C60(const P: TRec; X: TObject); begin end;
procedure T148.dep_005D1B2C; begin end;
function T148.dep_005D3190: Integer; begin end;
function T148.dep_005D31A8: Integer; begin end;
function T148.dep_005D3124: Boolean; begin end;
procedure T148.dep_005D1DF0(const P: TRec); begin end;
procedure T148.dep_005D1FA4(const P: TRec); begin end;
procedure T148.dep_005D2234(const P: TRec); begin end;
function TXRenderTree.dep_004C9D90: Integer; begin end;
procedure TXRenderTree.dep_005DC27C(const P: TRec); begin end;
procedure TXRenderTree.dep_005DB3FC(const P: TRec); begin end;
procedure TXRenderTree.sub_005DB610(const P: TRec; B: Boolean; C: Boolean);
begin
  F128.dep_005BB6A8;
  dep_008F6200 := 0;
  dep_008F61FC := 0;
  dep_008FB0D8 := 0;
  dep_008FA6F4 := 0;
  dep_008FA6F8 := 0;
  dep_008FA6FC := 0;
  dep_008FA700 := 0;
  dep_008FA704 := 0;
  dep_008FA708 := 0;
  dep_008FA70C := 0;
  dep_008FA710 := 0;
  dep_008F5C6C := 0;
  dep_008F5C70 := 0;
  dep_008F5C7C := 0;
  dep_008F5C80 := 0;
  dep_008F5C84 := 0;
  dep_008F5C88 := 0;
  dep_008FA56C := 0;
  dep_008FA570 := 0;
  dep_008FAB8C := 0;
  dep_008F5C74 := 0;
  dep_008F5C78 := 0;
  dep_008F6204 := 0;
  dep_008F6208 := 0;
  if FD0 then
  begin
    dep_005DC27C(P);
    if F13C.FA0 <> P.F3C then F13C.FA0 := P.F3C;
    if F13C.FA4 <> P.F40 then F13C.FA4 := P.F40;
    if F13C.F64 and F13C.F28C then
      F13C.V98(P, B, C)
    else
    begin
      F158.V38(False);
      FB4.FCC.F17C.FA4 := FB8.FFC;
      if FD3 then
      begin
        if FB8.FC4.dep_00592AA4 <> nil then
        begin
          FC4.FE0.dep_004E9A90(FB8.FA8.dep_00589840);
          FC4.FE4.F1C := FB8.FC4.dep_00592AA4.dep_004CA428.X + FBC.F11C.FB4.dep_004CA428.X;
          FC4.FE4.F20 := FB8.FC4.dep_00592AA4.dep_004CA428.Y + FBC.F11C.FB4.dep_004CA428.Y;
          FC4.FE4.F24 := FB8.FC4.dep_00592AA4.dep_004CA428.Z + FBC.F11C.FB4.dep_004CA428.Z;
          FC4.FE8.dep_00890CD0(FBC.F11C.FB4.dep_004CA428);
          FC4.FEC.dep_00890CD0(FB8.FC4.dep_00592AA4.dep_004CA3B8);
          FC4.dep_0081B924(FBC.F104);
          FC4.dep_0081B940(FBC.F108);
          FC4.dep_0081B964(0);
          FC4.FA0 := FB8.FC4.dep_00592A6C.FBC;
          FC4.F1A8 := FB8.FA8.dep_0058A6F0;
        end
        else
          FC4.FA0 := False;
      end
      else
        FC4.FA0 := False;
      FCC.FC6 := True;
      if F154 then
        case F14D of
          1:
            begin
              if F148.dep_005D316C <> F160 then F148.dep_005D3140(F160);
              if F148.dep_005D31EC <> F161 then F148.dep_005D31C0(F161);
              if F148.dep_005D323C <> F162 then F148.dep_005D3210(F162);
              if F160 and FBC.F11C.F364 then
                F148.F68.dep_005D60D4(FBC.F11C.F36C, FBC.F11C.F380, FBC.F11C.F394);
              if F155 then F155 := False;
              F148.dep_005D1C60(P, Self);
            end;
          0:
            if F155 then
            begin
              F148.dep_005D1B2C;
              F155 := False;
            end;
        end;
      FC4.F190.dep_0085B8CC((F14D = 1) and F148.dep_005D3124, F148.dep_005D316C, F148.dep_005D3190, F148.dep_005D31A8, F148.dep_005D31EC, F148.dep_005D323C);
      V9C(0, dep_004C9D90 - 1, P);
      if (dep_004B004C = 2) and (F14D = 1) and F148.dep_005D3124 and F148.dep_005D31EC then
        dep_005DB3FC(P);
      if FB8.FC8 <> nil then FB8.FC8.dep_00596CCC(P, B, False);
      FB8.dep_0059DD34(P);
      if F154 then
      begin
        case F14D of
          1:
            begin
              F148.F68.dep_005D6050(not FBC.F11C.F364, FB8.FFC);
              F148.dep_005D1DF0(P);
              F148.dep_005D1FA4(P);
              F148.dep_005D2234(P);
            end;
        end;
      end
      else
        F154 := True;
      F158.V38(True);
      F158.V98(P, False, True);
      FCC.FC6 := False;
      if F14C and FCC.F64 then
      begin
        FCC.V98(P, True, True);
        if FC8.F64 then FC8.dep_0051111C(P);
      end;
    end;
  end;
  F128.dep_005BB6D4;
end;

end.

unit GB0076C0D4;
interface
type
TGm = class
  function dep_005A2374(W: Word): Word;
  function dep_005A23AC: Byte;
  function dep_005A2204(W: Word): Boolean;
  function dep_005A22A4(W: Word): Boolean;
end;
TProgressTimes = record deltaTime, newTime: Double; end;
PProgressTimes = ^TProgressTimes;
TBase = class
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V04C; virtual; abstract;
  procedure V050; virtual; abstract;
  procedure V054; virtual; abstract;
  procedure V058; virtual; abstract;
  procedure V05C; virtual; abstract;
  procedure V060; virtual; abstract;
  procedure V064; virtual; abstract;
  procedure V068; virtual; abstract;
  procedure V06C; virtual; abstract;
  procedure V070; virtual; abstract;
  procedure V074; virtual; abstract;
  procedure V078; virtual; abstract;
  procedure V07C; virtual; abstract;
  procedure V080; virtual; abstract;
  procedure V084; virtual; abstract;
  procedure V088; virtual; abstract;
  procedure V08C; virtual; abstract;
  procedure V090; virtual; abstract;
  procedure V094; virtual; abstract;
  procedure V098; virtual; abstract;
  procedure V09C; virtual; abstract;
  procedure V0A0; virtual; abstract;
  procedure V0A4; virtual; abstract;
  procedure V0A8; virtual; abstract;
  procedure V0AC; virtual; abstract;
  procedure VB0(V: Integer); virtual; abstract;
  procedure VB4(V: Integer); virtual; abstract;
end;
TF384 = class
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V4C; virtual; abstract;
end;
TEv = class
  Pad0: array[0..$170-5] of Byte;
  F170: set of 0..7;
  procedure V000; virtual; abstract;
  procedure V004; virtual; abstract;
  procedure V008; virtual; abstract;
  procedure V00C; virtual; abstract;
  procedure V010; virtual; abstract;
  procedure V014; virtual; abstract;
  procedure V018; virtual; abstract;
  procedure V01C; virtual; abstract;
  procedure V020; virtual; abstract;
  procedure V024; virtual; abstract;
  procedure V028; virtual; abstract;
  procedure V02C; virtual; abstract;
  procedure V030; virtual; abstract;
  procedure V034; virtual; abstract;
  procedure V038; virtual; abstract;
  procedure V03C; virtual; abstract;
  procedure V040; virtual; abstract;
  procedure V044; virtual; abstract;
  procedure V048; virtual; abstract;
  procedure V04C; virtual; abstract;
  procedure V050; virtual; abstract;
  procedure V054; virtual; abstract;
  procedure V058; virtual; abstract;
  procedure V05C; virtual; abstract;
  procedure V060; virtual; abstract;
  procedure V064; virtual; abstract;
  procedure V068; virtual; abstract;
  procedure V06C; virtual; abstract;
  procedure V070; virtual; abstract;
  procedure V074; virtual; abstract;
  procedure V078; virtual; abstract;
  procedure V07C; virtual; abstract;
  procedure V080; virtual; abstract;
  procedure V084; virtual; abstract;
  procedure V088; virtual; abstract;
  procedure V08C; virtual; abstract;
  procedure V090; virtual; abstract;
  procedure V094; virtual; abstract;
  procedure V098; virtual; abstract;
  procedure V09C; virtual; abstract;
  procedure V0A0; virtual; abstract;
  procedure V0A4; virtual; abstract;
  procedure V0A8; virtual; abstract;
  procedure V0AC; virtual; abstract;
  procedure V0B0; virtual; abstract;
  procedure V0B4; virtual; abstract;
  procedure V0B8; virtual; abstract;
  procedure V0BC; virtual; abstract;
  procedure V0C0; virtual; abstract;
  procedure V0C4; virtual; abstract;
  procedure V0C8; virtual; abstract;
  procedure V0CC; virtual; abstract;
  procedure V0D0; virtual; abstract;
  procedure V0D4; virtual; abstract;
  procedure V0D8; virtual; abstract;
  procedure V0DC; virtual; abstract;
  procedure V0E0; virtual; abstract;
  procedure V0E4; virtual; abstract;
  procedure V0E8; virtual; abstract;
  procedure V0EC; virtual; abstract;
  procedure V0F0; virtual; abstract;
  procedure V0F4; virtual; abstract;
  procedure V0F8; virtual; abstract;
  procedure V0FC; virtual; abstract;
  procedure V100; virtual; abstract;
  procedure V104; virtual; abstract;
  procedure V108; virtual; abstract;
  procedure V10C; virtual; abstract;
  procedure V110; virtual; abstract;
  procedure V114; virtual; abstract;
  procedure V118; virtual; abstract;
  procedure V11C; virtual; abstract;
  procedure V120; virtual; abstract;
  procedure V124; virtual; abstract;
  procedure V128(Sender: TObject; var B: Boolean); virtual; abstract;
  procedure V12C(Sender: TObject; var W: Word; B: Byte); virtual; abstract;
  procedure V130(Sender: TObject; var W: Word; B: Byte); virtual; abstract;
  procedure V134(Sender: TObject; var W: Word; B: Byte); virtual; abstract;
end;
TF50 = class
  function dep_004D1860: Integer;
  function dep_004D1868: Integer;
end;
TF5C = class
  Pad0: array[0..$50-5] of Byte;
  F50: TF50;
  procedure dep_004CFEDC;
  procedure dep_004CFEE0;
end;
TF35C = class
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
end;
TItm = class
  Pad0: array[0..$18-5] of Byte;
  F18: Byte;
  Pad1: array[0..$20-$19-1] of Byte;
  F20: Byte;
  F21: Boolean;
end;
TPtrs = array[0..1000] of Pointer;
PPtrs = ^TPtrs;
TLst = class
  Pad0: Integer;
  F8: PPtrs;
  FC: Integer;
end;
TX0076C0D4 = class(TBase)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TF5C;
  F60: Integer;
  F64: Boolean;
  Pad1: array[0..$A8-$65-1] of Byte;
  FA8: Integer;
  FAC: Integer;
  Pad2: array[0..$280-$B0-1] of Byte;
  F280: TLst;
  F284: Word;
  F286: Byte;
  Pad3: Byte;
  F288: Single;
  Pad4: array[0..$294-$28C-1] of Byte;
  F294: Single;
  F298: Single;
  F29C: Single;
  F2A0: Integer;
  F2A4: Integer;
  Pad5: array[0..$2B0-$2A8-1] of Byte;
  F2B0: TBase;
  F2B4: TBase;
  F2B8: TBase;
  Pad6: array[0..$324-$2BC-1] of Byte;
  F324: TObject;
  Pad7: array[0..$348-$328-1] of Byte;
  F348: Integer;
  Pad8: Integer;
  F350: Double;
  F358: Boolean;
  F359: Boolean;
  Pad9: array[0..$35C-$35A-1] of Byte;
  F35C: TF35C;
  F360: Integer;
  F364: Integer;
  F368: Integer;
  F36C: Integer;
  Pad10: array[0..$380-$370-1] of Byte;
  F380: Boolean;
  Pad11: array[0..$384-$381-1] of Byte;
  F384: TF384;
  function dep_0076C044(V: Integer): Boolean;
  procedure dep_00770C4C(P: PProgressTimes);
  procedure dep_00770DF4;
  procedure dep_0076CAC4;
  procedure dep_0076C9C0;
  procedure dep_0076CAF4;
  procedure dep_0076D678(It: TItm);
  procedure dep_0076E990(var W: Word; B: Byte);
  procedure dep_0076D0BC;
  procedure dep_0076C95C;
  procedure dep_007711AC(P: PProgressTimes);
  function dep_0076B894: Boolean;
  procedure dep_0076CCD4;
  procedure dep_0086C8DC(P: PProgressTimes);
  procedure sub_0076C0D4(P: PProgressTimes);
end;
var dep_005A2184: TGm;
function dep_00867F24: TEv;
implementation
function TGm.dep_005A2374(W: Word): Word; begin Result := 0; end;
function TGm.dep_005A23AC: Byte; begin Result := 0; end;
function TGm.dep_005A2204(W: Word): Boolean; begin Result := False; end;
function TGm.dep_005A22A4(W: Word): Boolean; begin Result := False; end;
function TF50.dep_004D1860: Integer; begin Result := 0; end;
function TF50.dep_004D1868: Integer; begin Result := 0; end;
procedure TF5C.dep_004CFEDC; begin end;
procedure TF5C.dep_004CFEE0; begin end;
function TX0076C0D4.dep_0076C044(V: Integer): Boolean; begin Result := False; end;
procedure TX0076C0D4.dep_00770C4C(P: PProgressTimes); begin end;
procedure TX0076C0D4.dep_00770DF4; begin end;
procedure TX0076C0D4.dep_0076CAC4; begin end;
procedure TX0076C0D4.dep_0076C9C0; begin end;
procedure TX0076C0D4.dep_0076CAF4; begin end;
procedure TX0076C0D4.dep_0076D678(It: TItm); begin end;
procedure TX0076C0D4.dep_0076E990(var W: Word; B: Byte); begin end;
procedure TX0076C0D4.dep_0076D0BC; begin end;
procedure TX0076C0D4.dep_0076C95C; begin end;
procedure TX0076C0D4.dep_007711AC(P: PProgressTimes); begin end;
function TX0076C0D4.dep_0076B894: Boolean; begin Result := False; end;
procedure TX0076C0D4.dep_0076CCD4; begin end;
procedure TX0076C0D4.dep_0086C8DC(P: PProgressTimes); begin end;
function dep_00867F24: TEv; begin Result := nil; end;
procedure TX0076C0D4.sub_0076C0D4(P: PProgressTimes);
var
  Fr: Single;
  W: Word;
  W2: Word;
  Ok: Boolean;
  B, Changed: Boolean;
  I, J: Integer;
begin
  while False and (@P = nil) do ;
  F5C.dep_004CFEDC;
  if dep_0076C044(F2A0) then
    F2A0 := 0;
  F384.V4C;
  dep_00770C4C(P);
  F5C.dep_004CFEE0;
  dep_00770DF4;
  if (F35C <> nil) and (F35C.F74 = 2) then
  begin
    if (F5C <> nil) and (F5C.F50 <> nil) then
    begin
      VB0(F5C.F50.dep_004D1860);
      VB4(F5C.F50.dep_004D1868);
    end;
    F2B0.VB0(FA8);
    F2B0.VB4(FAC);
    F2B4.VB0(FA8);
    F2B4.VB4(FAC);
    F2B8.VB0(FA8);
    F2B8.VB4(FAC);
    if F380 then
    begin
      dep_0076CAC4;
      dep_0076C9C0;
      dep_0076CAF4;
      F380 := False;
    end;
    B := F294 <= 0;
    B := B;
    B := B;
    B := B;
    if B then
      F294 := F288;
    if (dep_00867F24 <> nil) and (1 in dep_00867F24.F170) then
    begin
      W := dep_005A2184.dep_005A2374(0);
      if W > 0 then
      begin
        if W < 32 then
        begin
          W2 := dep_005A2184.dep_005A2374(32);
          if W2 > 0 then
            W := W2;
        end;
        Changed := False;
        if F284 <> W then
        begin
          if F284 <> 0 then
            dep_00867F24.V134(Self, F284, F286);
          dep_00867F24.V130(Self, W, dep_005A2184.dep_005A23AC);
          F294 := F288 * 10;
          Changed := True;
        end;
        if Changed or B then
        begin
          dep_00867F24.V12C(Self, W, dep_005A2184.dep_005A23AC);
          Ok := dep_005A2184.dep_005A2204(W);
          if Ok then
            dep_00867F24.V128(Self, Ok);
        end;
        F284 := W;
        F286 := dep_005A2184.dep_005A23AC;
      end
      else if F284 <> 0 then
      begin
        dep_00867F24.V134(Self, F284, F286);
        F284 := 0;
      end;
      if B then
        for I := F280.FC - 1 downto 0 do
          if (TItm(F280.F8^[I]).F18 = 3) and (TItm(F280.F8^[I]).F20 = 1) and TItm(F280.F8^[I]).F21 then
            dep_0076D678(TItm(F280.F8^[I]));
    end
    else if B then
    begin
      if F324 <> nil then
        for W := 1 to 255 do
          if dep_005A2184.dep_005A22A4(W) then
          begin
            W2 := W;
            dep_0076E990(W2, dep_005A2184.dep_005A23AC);
          end;
      for J := F280.FC - 1 downto 0 do
        if (TItm(F280.F8^[J]).F18 = 3) and (TItm(F280.F8^[J]).F20 = 1) then
          dep_0076D678(TItm(F280.F8^[J]));
    end;
    F294 := F294 - P.deltaTime;
    F298 := F298 - P.deltaTime;
    if F298 < 0 then
    begin
      F298 := 0;
      F2A0 := 0;
      F2A4 := 0;
    end;
    F29C := F29C - P.deltaTime;
    if F29C < 0 then
    begin
      F29C := 0;
      dep_0076D0BC;
    end;
    if F359 then
      dep_0076C95C;
    dep_007711AC(P);
    if F358 and (F348 > 0) and F64 then
    begin
      F350 := P.deltaTime * 1000 / F348 + F350;
      if F350 > 1 then
        if not dep_0076B894 then
        begin
          Fr := Frac(F350);
          dep_0076CCD4;
          F350 := Fr;
        end;
    end;
    dep_0086C8DC(P);
    F360 := F368;
    F364 := F36C;
  end;
end;

end.

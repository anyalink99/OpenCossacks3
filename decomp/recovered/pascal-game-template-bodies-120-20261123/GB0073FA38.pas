unit GB0073FA38;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TC007C3160 = class(TObject) end;
TItem = class(TObject)
  function dep_007CCFF8: Boolean;
  function dep_007CD1E0(const A, B: TVec4; var R: TVec4; Z: Integer): Boolean;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TItem;
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  procedure dep_0089E0F0(I: Integer);
  function dep_0089DF30(I: Integer): TItem;
end;
TG1 = class(TObject)
  procedure dep_00821BB8(L: TL; const P: TVec3; const A: TVec3);
end;
TG2 = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  procedure V12; virtual; abstract;
  procedure V13; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V15; virtual; abstract;
  procedure V16; virtual; abstract;
  procedure V17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V19; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V21; virtual; abstract;
  procedure V22; virtual; abstract;
  procedure V23; virtual; abstract;
  procedure V24; virtual; abstract;
  function V25(const A, B: TVec4; var R: TVec4; Z: Integer): Boolean; virtual; abstract;
end;
TF4 = class(TObject)
  function dep_00710238: TG1;
  function dep_007101F8: TG2;
end;
TX = class(TObject)
  F4: TF4;
  Pad0: array[8..$18B] of Byte;
  F18C: TL;
  function sub_0073FA38(L: TL; const P2: TVec3; const A10: TVec3; var OutObj: TItem; var OutVec: TVec3): Boolean;
end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A3308(const A: TVec3): TVec3;
function dep_004A215C(const V: TVec4): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A3930(const A, B: TVec4): Single;
implementation
function TItem.dep_007CCFF8: Boolean; begin Result := False; end;
function TItem.dep_007CD1E0(const A, B: TVec4; var R: TVec4; Z: Integer): Boolean; begin Result := False; end;
function TItem.dep_004C9D90: Integer; begin Result := 0; end;
function TItem.dep_004C9D70(I: Integer): TItem; begin Result := nil; end;
procedure TL.dep_0089E0F0(I: Integer); begin end;
function TL.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
procedure TG1.dep_00821BB8(L: TL; const P: TVec3; const A: TVec3); begin end;
function TF4.dep_00710238: TG1; begin Result := nil; end;
function TF4.dep_007101F8: TG2; begin Result := nil; end;
function dep_004A21C8(const V: TVec3; W: Single): TVec4; begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A3308(const A: TVec3): TVec3; begin end;
function dep_004A215C(const V: TVec4): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3930(const A, B: TVec4): Single; begin Result := 0; end;
function TX.sub_0073FA38(L: TL; const P2: TVec3; const A10: TVec3; var OutObj: TItem; var OutVec: TVec3): Boolean;
var V10, V20, V30: TVec4; Found: Boolean; V48: TVec4; I: Integer;

  procedure dep_0073F8F8(O: TItem; G: TItem);
  var K: Integer;
  begin
    if G = nil then Exit;
    for K := 1 to G.dep_004C9D90 - 1 do
      if G.dep_004C9D70(K).dep_007CCFF8 then
      begin
        if G.dep_004C9D70(K).dep_007CD1E0(V20, V30, V10, 0) then
          if not Found then
          begin
            Found := True;
            OutVec := dep_004A215C(V10);
            OutObj := O;
          end
          else if dep_004A3910(dep_004A215C(V20), OutVec) > dep_004A3930(V20, V10) then
          begin
            OutVec := dep_004A215C(V10);
            OutObj := O;
          end;
        dep_0073F8F8(O, G.dep_004C9D70(K));
      end;
  end;

begin
  L := L;
  V20 := dep_004A21C8(P2, 1);
  V30 := dep_004A21C8(dep_004A3308(dep_004A2504(A10, P2)), 0);
  if L = nil then
    L := F18C;
  L.dep_0089E0F0(0);
  F4.dep_00710238.dep_00821BB8(L, P2, A10);
  OutObj := nil;
  Found := False;
  for I := 0 to L.FC - 1 do
    if (TObject(L.dep_0089DF30(I)) is TC007C3160) and L.dep_0089DF30(I).dep_007CCFF8 then
    begin
      if L.dep_0089DF30(I).dep_007CD1E0(V20, V30, V10, 0) then
        if not Found then
        begin
          Found := True;
          OutVec := dep_004A215C(V10);
          OutObj := L.dep_0089DF30(I);
        end
        else if dep_004A3910(dep_004A215C(V20), OutVec) > dep_004A3930(V20, V10) then
        begin
          OutVec := dep_004A215C(V10);
          OutObj := L.dep_0089DF30(I);
        end;
      dep_0073F8F8(L.dep_0089DF30(I), L.dep_0089DF30(I));
    end;
  if OutObj <> nil then
  if Found then
    if F4.dep_007101F8.V25(V20, V30, V48, 0) then
    begin
      V10 := dep_004A21C8(OutVec, 0);
      if dep_004A3930(V20, V48) < dep_004A3930(V20, V10) then
      begin
        OutVec := dep_004A215C(V48);
        OutObj := nil;
        Found := False;
      end;
    end;
  Result := Found;
end;
end.

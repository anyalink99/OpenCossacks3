unit GB007254AC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TBoolMap = array of array of Boolean;
TD004A9B84 = class(TObject)
  constructor dep_004A9B84;
  function dep_004A9D98(I: Integer): TVec3;
  procedure dep_004A96C4;
  procedure dep_004A9C10(const V: TVec3);
end;
TC004A89AC = class(TD004A9B84) end;
TD00424DAC = class(TObject)
  function dep_00424DAC(P: Pointer): Integer;
end;
TItem = class(TObject)
  F4, F8, FC: Integer;
  F10: TVec3;
  F1C, F20, F24: Integer;
  F28: TD00424DAC;
  F2C: array[0..14] of Integer;
  F68, F6C: Pointer;
  F70: Boolean;
end;
TL = class(TObject)
  F4, F8, FC: Integer;
  function dep_007E60FC(I: Integer): TItem;
end;
TF94 = class(TObject)
  F4: Integer;
end;
TF5C = class(TObject)
  F4: array[0..35] of Integer;
  F94: TF94;
  F98: TL;
end;
TL89 = class(TObject)
  F4, F8, FC: Integer;
  function dep_0089DF30(I: Integer): Pointer;
end;
TB618 = class(TObject)
  function dep_004AA618(I: Integer): Boolean;
end;
TGX = class(TObject)
  F4, F8, FC: Integer;
  F10, F14: TL89;
  F18: Integer;
  F1C: TB618;
  procedure dep_00808580(A: Integer; B: TD004A9B84; C, D, E, F: Integer);
end;
TE8 = class(TObject)
  F4: array[0..68] of Integer;
  F118: Single;
end;
TGY = class(TObject)
  F4: array[0..51] of Integer;
  FD4, FD8: Integer;
  FDC, FE0, FE4: Integer;
  FE8: TE8;
end;
TPosObj = class(TObject)
  function dep_00890D28: TVec3;
end;
TObjX = class(TObject)
  F4: array[0..15] of Integer;
  F44: TPosObj;
end;
TF10b = class(TObject)
  function dep_0080CA14: Integer;
  function dep_0080C858(I: Integer): TObjX;
end;
TF10 = class(TObject)
  function dep_00710220: TF10b;
end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: TF10;
  F14, F18, F1C, F20, F24, F28: Integer;
  F2C: Boolean;
  F30: array[0..9] of Integer;
  F58: TD004A9B84;
  F5C: TF5C;
  F60: array[0..20] of Integer;
  FB4, FB8: TBoolMap;
  function dep_0071D8C0: TGX;
  function dep_0071D89C: TGY;
  procedure sub_007254AC;
end;
function dep_008CE498(const S: AnsiString): AnsiString;
function dep_00439FEC(const X: Extended): Integer;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
constructor TD004A9B84.dep_004A9B84; begin end;
function TD004A9B84.dep_004A9D98(I: Integer): TVec3; begin end;
procedure TD004A9B84.dep_004A96C4; begin end;
procedure TD004A9B84.dep_004A9C10(const V: TVec3); begin end;
function TD00424DAC.dep_00424DAC(P: Pointer): Integer; begin Result := 0; end;
function TL.dep_007E60FC(I: Integer): TItem; begin Result := nil; end;
function TL89.dep_0089DF30(I: Integer): Pointer; begin Result := nil; end;
function TB618.dep_004AA618(I: Integer): Boolean; begin Result := False; end;
procedure TGX.dep_00808580(A: Integer; B: TD004A9B84; C, D, E, F: Integer); begin end;
function TPosObj.dep_00890D28: TVec3; begin end;
function TF10b.dep_0080CA14: Integer; begin Result := 0; end;
function TF10b.dep_0080C858(I: Integer): TObjX; begin Result := nil; end;
function TF10.dep_00710220: TF10b; begin Result := nil; end;
function TX.dep_0071D8C0: TGX; begin Result := nil; end;
function TX.dep_0071D89C: TGY; begin Result := nil; end;
function dep_008CE498(const S: AnsiString): AnsiString; begin end;
function dep_00439FEC(const X: Extended): Integer; begin Result := 0; end;
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;
procedure TX.sub_007254AC;
var
  J, StartIdx, L10, W, H: Integer;
  Obj: TD004A9B84;
  List: TL;
  I, K, N, MW, MH: Integer;
  V, VA, VB: TVec3;
begin
  dep_008CE498('Adding castle roads');
  if F5C.F94 <> nil then
  begin
    W := dep_00439FEC(F58.dep_004A9D98(0).X);
    H := dep_00439FEC(F58.dep_004A9D98(0).Z);
    Obj := TC004A89AC.dep_004A9B84;
    StartIdx := F10.dep_00710220.dep_0080CA14;
    List := F5C.F98;
    for I := 0 to List.FC - 1 do
    begin
      List.dep_007E60FC(I).F68 := nil;
      List.dep_007E60FC(I).F6C := nil;
    end;
    List := F5C.F98;
    with List do
    for I := 0 to FC - 1 do
      for K := I + 1 to FC - 1 do
        if dep_007E60FC(I).F28.dep_00424DAC(dep_007E60FC(K)) > -1 then
        begin
          Obj.dep_004A96C4;
          VA := dep_004A2338(dep_007E60FC(I).F10, dep_004A2144(W, 0, H));
          VB := dep_004A2338(dep_007E60FC(K).F10, dep_004A2144(W, 0, H));
          Obj.dep_004A9C10(VA);
          Obj.dep_004A9C10(VB);
          dep_0071D8C0.dep_00808580(F5C.F94.F4, Obj, 0, 0, 0, 0);
          for J := 0 to dep_0071D8C0.F10.FC - 1 do
          begin
          if (dep_007E60FC(I).F68 = nil) or (dep_007E60FC(I).F6C = nil) then
            if dep_004A3910(VA, Obj.dep_004A9D98(J)) < 1e-6 then
            begin
              dep_007E60FC(I).F70 := dep_0071D8C0.F1C.dep_004AA618(J);
              dep_007E60FC(I).F68 := dep_0071D8C0.F10.dep_0089DF30(J);
              dep_007E60FC(I).F6C := dep_0071D8C0.F14.dep_0089DF30(J);
            end;
          if (dep_007E60FC(K).F68 = nil) or (dep_007E60FC(K).F6C = nil) then
            if dep_004A3910(VB, Obj.dep_004A9D98(J)) < 1e-6 then
            begin
              dep_007E60FC(K).F70 := dep_0071D8C0.F1C.dep_004AA618(J);
              if J = 0 then
                dep_007E60FC(K).F70 := not dep_007E60FC(K).F70;
              dep_007E60FC(K).F68 := dep_0071D8C0.F10.dep_0089DF30(J);
              dep_007E60FC(K).F6C := dep_0071D8C0.F14.dep_0089DF30(J);
            end;
          end;
        end;
    N := F10.dep_00710220.dep_0080CA14;
    MW := dep_0071D89C.FD4;
    MH := dep_0071D89C.FD8;
    if F2C then
      L10 := dep_00439FEC(dep_0071D89C.FE8.F118)
    else
      L10 := 0;
    for I := StartIdx to N - 1 do
    begin
      V := F10.dep_00710220.dep_0080C858(I).F44.dep_00890D28;
      if dep_004A6B30(dep_00439FEC(V.X) + MW div 2, 0, MW - 1) then
        if dep_004A6B30(dep_00439FEC(V.Z) + MH div 2, 0, MH - 1) then
        begin
          FB8[dep_00439FEC(V.X) + L10 + MW div 2][dep_00439FEC(V.Z) + L10 + MH div 2] := True;
          FB4[dep_00439FEC(V.X) + L10 + MW div 2][dep_00439FEC(V.Z) + L10 + MH div 2] := True;
        end;
    end;
    Obj.Destroy;
  end;
end;
end.

unit GB0084757C;
interface
type
TV3 = record X, Y, Z: Single; end;
TBase = class(TObject)
  Pad0: Integer;
  F8: Integer;
  procedure dep_004A96C4;
  procedure dep_004A9770(A, B: Integer);
  procedure dep_004A96E8(I: Integer);
end;
TVL = class(TBase)
  procedure dep_004A9D04(X, Y, Z: Single);
  function dep_004A9D98(I: Integer): TV3;
end;
TFL = class(TBase)
  constructor dep_004AA724;
  procedure dep_004AA7AC(A: Single);
  function dep_004AA7E0(I: Integer): Single;
end;
TFLC = class of TFL;
TIL = class(TBase)
  constructor dep_004AA4E4;
  procedure dep_004AA56C(I: Integer);
  function dep_004AA618(I: Integer): Integer;
end;
TILC = class of TIL;
TS = class(TVL)
  procedure sub_0084757C(var L: TVL);
end;
var dep_004A8E2C: TFLC; dep_004A8D5C: TILC;
function dep_005109DC(A, B, C, D, E, F: Single): Boolean;
function dep_0051098C(A, B, C, D, E, F: Single): Boolean;
procedure dep_00510718(var A, B, C: Single; P1, P2, P3, P4, P5, P6: Single; var D: Single);
function dep_00510A18(A, B, C, D, E: Single): Boolean;
function dep_004A22F4(X, Y, Z: Single): TV3;
procedure dep_004A328C(var V: TV3);
function dep_0050DBF0(Y, X: Single): Single;
function dep_004A6B30(A, B, C: Single): Boolean;
implementation
procedure TBase.dep_004A96C4; begin end;
procedure TBase.dep_004A9770(A, B: Integer); begin end;
procedure TBase.dep_004A96E8(I: Integer); begin end;
procedure TVL.dep_004A9D04(X, Y, Z: Single); begin end;
function TVL.dep_004A9D98(I: Integer): TV3; begin end;
constructor TFL.dep_004AA724; begin end;
procedure TFL.dep_004AA7AC(A: Single); begin end;
function TFL.dep_004AA7E0(I: Integer): Single; begin Result := 0; end;
constructor TIL.dep_004AA4E4; begin end;
procedure TIL.dep_004AA56C(I: Integer); begin end;
function TIL.dep_004AA618(I: Integer): Integer; begin Result := 0; end;
function dep_005109DC(A, B, C, D, E, F: Single): Boolean; begin Result := False; end;
function dep_0051098C(A, B, C, D, E, F: Single): Boolean; begin Result := False; end;
procedure dep_00510718(var A, B, C: Single; P1, P2, P3, P4, P5, P6: Single; var D: Single); begin end;
function dep_00510A18(A, B, C, D, E: Single): Boolean; begin Result := False; end;
function dep_004A22F4(X, Y, Z: Single): TV3; begin end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_0050DBF0(Y, X: Single): Single; begin Result := 0; end;
function dep_004A6B30(A, B, C: Single): Boolean; begin Result := False; end;

procedure TS.sub_0084757C(var L: TVL);
var
  Ok, F1, F2: Boolean;
  X1, Y1, X2, Y2: Single;
  A1, A2, A3: Single;
  L1: TFL;
  L2: TIL;
  V: TV3;
  I, J, K: Integer;
begin
  L.dep_004A96C4;
  for I := F8 - 1 downto 0 do
    for J := F8 - 1 downto 0 do
      if I <> J then
        if dep_005109DC(dep_004A9D98(J).X, dep_004A9D98(J).Y, dep_004A9D98(J).Z, dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z) then
          dep_004A96E8(I);
  for I := F8 - 1 downto 0 do
  begin
    Ok := True;
    for J := F8 - 1 downto 0 do
      if I <> J then
        if dep_0051098C(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z, dep_004A9D98(J).X, dep_004A9D98(J).Y, dep_004A9D98(J).Z) then
        begin
          Ok := False;
          Break;
        end;
    if Ok then
    begin
      L.dep_004A9D04(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z);
      L.dep_004A9D04(0, 2 * Pi, 0);
      dep_004A96E8(I);
    end;
  end;
  L1 := dep_004A8E2C.dep_004AA724;
  L2 := dep_004A8D5C.dep_004AA4E4;
  for I := 0 to F8 - 1 do
  begin
    L1.dep_004A96C4;
    L2.dep_004A96C4;
    for J := 0 to F8 - 1 do
      if I <> J then
        if dep_0051098C(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z, dep_004A9D98(J).X, dep_004A9D98(J).Y, dep_004A9D98(J).Z) then
        begin
          dep_00510718(X1, Y1, X2, dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z, dep_004A9D98(J).X, dep_004A9D98(J).Y, dep_004A9D98(J).Z, Y2);
          F1 := False;
          F2 := False;
          for K := 0 to F8 - 1 do
            if (K <> J) and (K <> I) then
            begin
              if dep_00510A18(dep_004A9D98(K).X, dep_004A9D98(K).Y, dep_004A9D98(K).Z, X1, Y1) then F1 := True;
              if dep_00510A18(dep_004A9D98(K).X, dep_004A9D98(K).Y, dep_004A9D98(K).Z, X2, Y2) then F2 := True;
            end;
          if not F1 then
          begin
            V := dep_004A22F4(X1 - dep_004A9D98(I).X, Y1 - dep_004A9D98(I).Y, 0);
            dep_004A328C(V);
            A1 := dep_0050DBF0(V.Y, V.X);
            if A1 < 0 then A1 := A1 + 2 * Pi;
            L1.dep_004AA7AC(A1);
            L2.dep_004AA56C(J);
          end;
          if not F2 then
          begin
            V := dep_004A22F4(X2 - dep_004A9D98(I).X, Y2 - dep_004A9D98(I).Y, 0);
            dep_004A328C(V);
            A2 := dep_0050DBF0(V.Y, V.X);
            if A2 < 0 then A2 := A2 + 2 * Pi;
            L1.dep_004AA7AC(A2);
            L2.dep_004AA56C(J);
          end;
        end;
    if L1.F8 > 0 then
    begin
      for J := 0 to L1.F8 - 1 do
        for K := L1.F8 - 1 downto J + 1 do
          if L1.dep_004AA7E0(K - 1) > L1.dep_004AA7E0(K) then
          begin
            L1.dep_004A9770(K, K - 1);
            L2.dep_004A9770(K, K - 1);
          end;
      A1 := L1.dep_004AA7E0(0);
      A2 := L1.dep_004AA7E0(1);
      V := dep_004A22F4(dep_004A9D98(L2.dep_004AA618(0)).X - dep_004A9D98(I).X, dep_004A9D98(L2.dep_004AA618(0)).Y - dep_004A9D98(I).Y, 0);
      dep_004A328C(V);
      A3 := dep_0050DBF0(V.Y, V.X);
      if A3 < 0 then A3 := A3 + 2 * Pi;
      if dep_004A6B30(A3, A1, A2) then
      begin
        for J := 0 to L1.F8 div 2 - 2 do
        begin
          L.dep_004A9D04(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z);
          L.dep_004A9D04(L1.dep_004AA7E0(J * 2 + 1), L1.dep_004AA7E0(J * 2 + 2), 0);
        end;
        L.dep_004A9D04(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z);
        L.dep_004A9D04(L1.dep_004AA7E0(L1.F8 - 1), L1.dep_004AA7E0(0), 0);
      end
      else
        for J := 0 to L1.F8 div 2 - 1 do
        begin
          L.dep_004A9D04(dep_004A9D98(I).X, dep_004A9D98(I).Y, dep_004A9D98(I).Z);
          L.dep_004A9D04(L1.dep_004AA7E0(J * 2), L1.dep_004AA7E0(J * 2 + 1), 0);
        end;
    end;
  end;
  L1.Free;
  L2.Free;
end;
end.

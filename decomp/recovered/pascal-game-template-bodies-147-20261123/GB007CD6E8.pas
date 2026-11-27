unit GB007CD6E8;
interface
type
TVec4 = record
  X, Y, Z, W: Single;
end;
TMat = packed record
  M: array[0..15] of Single;
end;
TRecA4 = packed record
  A: array[0..3] of Integer;
end;
TO94 = class
  function dep_004A396C(const V: TVec4): Single;
  function dep_004A77F8(var R: TRecA4; const V1: TVec4; S: Single; const V2: TVec4; var V3: TVec4): Boolean;
  function dep_004A3930(const V: TVec4): Single;
  procedure dep_005104C0(const V: TVec4; var R: TRecA4);
end;
TFA0 = class
  Pad: array[0..$EC-4-1] of Byte;
  FEC: Byte;
  function dep_005530DC(X: Integer): TMat;
end;
TFA4 = class
  Pad: array[0..$9B] of Byte;
  FA0: TFA0;
  Pad2: array[0..$B4-$A4-1] of Byte;
  FB4: Integer;
  function dep_00569740(M1, M2: TMat; O: TO94; var R: TRecA4; S1, S2: Single; const V1, V2: TVec4): Boolean;
  function dep_00569710(O: TO94; var R: TRecA4; S1, S2: Single; const V1, V2: TVec4): Boolean;
end;
TNode = class
  Pad: array[0..$9F] of Byte;
  FA4: TFA4;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TNode;
end;
TItem = class
  Pad: array[0..7] of Byte;
  FC: TNode;
end;
TL98 = class
  function dep_0081FBC4: Integer;
  function dep_0081FBCC(I: Integer): TItem;
end;
TX = class
  Pad: array[0..$93] of Byte;
  F98: TL98;
  function M(O94: TO94; const V: TVec4; S14: Single; var P10, PC, P8: TVec4): Boolean;
end;
function dep_007CCFF8(N: TNode): Boolean;
function dep_007CD02C(N: TNode): Boolean;
function dep_007CD060(N: TNode): Boolean;
procedure dep_004A50B8(var M: TMat);
procedure dep_004A3418(var V: TVec4);
implementation
function TO94.dep_004A396C(const V: TVec4): Single; begin Result := 0; end;
function TO94.dep_004A77F8(var R: TRecA4; const V1: TVec4; S: Single; const V2: TVec4; var V3: TVec4): Boolean; begin Result := False; end;
function TO94.dep_004A3930(const V: TVec4): Single; begin Result := 0; end;
procedure TO94.dep_005104C0(const V: TVec4; var R: TRecA4); begin end;
function TFA0.dep_005530DC(X: Integer): TMat; begin end;
function TFA4.dep_00569740(M1, M2: TMat; O: TO94; var R: TRecA4; S1, S2: Single; const V1, V2: TVec4): Boolean; begin Result := False; end;
function TFA4.dep_00569710(O: TO94; var R: TRecA4; S1, S2: Single; const V1, V2: TVec4): Boolean; begin Result := False; end;
function TNode.dep_004C9D90: Integer; begin Result := 0; end;
function TNode.dep_004C9D70(I: Integer): TNode; begin Result := nil; end;
function TL98.dep_0081FBC4: Integer; begin Result := 0; end;
function TL98.dep_0081FBCC(I: Integer): TItem; begin Result := nil; end;
function dep_007CCFF8(N: TNode): Boolean; begin Result := False; end;
function dep_007CD02C(N: TNode): Boolean; begin Result := False; end;
function dep_007CD060(N: TNode): Boolean; begin Result := False; end;
procedure dep_004A50B8(var M: TMat); begin end;
procedure dep_004A3418(var V: TVec4); begin end;
function TX.M(O94: TO94; const V: TVec4; S14: Single; var P10, PC, P8: TVec4): Boolean;
var M40: TMat; V50: TVec4; M90: TMat; RA4: TRecA4; SA8: Single;
  VBC, VCC, VDC: TVec4; I: Integer; Node: TNode;
  procedure Touch;
  begin
    M40.M[0] := 0; V50.X := 0; M90.M[0] := 0; O94 := nil; RA4.A[0] := 0; SA8 := 0; Result := False;
    VBC.X := 0; VCC.X := 0; VDC.X := 0;
  end;
  procedure dep_007CD2E8(Node: TNode);
  var I: Integer;
  begin
    for I := 1 to Node.dep_004C9D90 - 1 do
      if dep_007CCFF8(Node.dep_004C9D70(I)) and dep_007CD02C(Node.dep_004C9D70(I)) then
      begin
        if dep_007CD060(Node.dep_004C9D70(I)) and (Node.dep_004C9D70(I).FA4.FA0.FEC = 3) then
        begin
          M90 := Node.dep_004C9D70(I).FA4.FA0.dep_005530DC(Node.dep_004C9D70(I).FA4.FB4);
          M40 := M90;
          dep_004A50B8(M40);
          if Node.dep_004C9D70(I).FA4.dep_00569740(M90, M40, O94, RA4, SA8, S14, PC, P8) and
            O94.dep_004A77F8(RA4, PC, S14, P10, V50) then
          begin
            if O94.dep_004A396C(P10) > O94.dep_004A396C(V50) then P10 := V50;
            if not Result or (O94.dep_004A396C(VBC) > O94.dep_004A396C(P10)) then
            begin
              VBC := P10; VCC := PC; VDC := P8; Result := True;
            end;
          end;
        end
        else
        begin
          if Node.dep_004C9D70(I).FA4.dep_00569710(O94, RA4, SA8, S14, PC, P8) and
            O94.dep_004A77F8(RA4, PC, S14, P10, V50) then
          begin
            if O94.dep_004A396C(P10) > O94.dep_004A396C(V50) then P10 := V50;
            if not Result or (O94.dep_004A396C(VBC) > O94.dep_004A396C(P10)) then
            begin
              VBC := P10; VCC := PC; VDC := P8; Result := True;
            end;
          end;
        end;
        dep_007CD2E8(Node.dep_004C9D70(I));
      end;
  end;
begin
  Result := False;
  VBC := V;
  VCC := V;
  SA8 := O94.dep_004A3930(V);
  if SA8 < 1E-6 then Exit;
  O94.dep_005104C0(V, RA4);
  for I := 0 to F98.dep_0081FBC4 - 1 do
    if dep_007CCFF8(F98.dep_0081FBCC(I).FC) and dep_007CD02C(F98.dep_0081FBCC(I).FC) then
    begin
      Node := F98.dep_0081FBCC(I).FC;
      if dep_007CD060(Node) and (Node.FA4.FA0.FEC = 3) then
      begin
        M90 := Node.FA4.FA0.dep_005530DC(Node.FA4.FB4);
        M40 := M90;
        dep_004A50B8(M40);
        if TFA4(Integer(Node.FA4) * 1).dep_00569740(M90, M40, O94, RA4, SA8, S14, PC, P8) and
          O94.dep_004A77F8(RA4, PC, S14, P10, V50) then
        begin
          if O94.dep_004A396C(P10) > O94.dep_004A396C(V50) then P10 := V50;
          if not Result or (O94.dep_004A396C(VBC) > O94.dep_004A396C(P10)) then
          begin
            VBC := P10; VCC := PC; VDC := P8; Result := True;
          end;
        end;
      end
      else
      begin
        if Node.FA4.dep_00569710(TO94(Integer(O94) * 1), RA4, SA8, S14, PC, P8) and
          O94.dep_004A77F8(RA4, PC, S14, P10, V50) then
        begin
          if O94.dep_004A396C(P10) > O94.dep_004A396C(V50) then P10 := V50;
          if not Result or (O94.dep_004A396C(VBC) > O94.dep_004A396C(P10)) then
          begin
            VBC := P10; VCC := PC; VDC := P8; Result := True;
          end;
        end;
      end;
      dep_007CD2E8(F98.dep_0081FBCC(I).FC);
    end;
  P10 := VBC;
  PC := VCC;
  P8 := VDC;
  if Result then dep_004A3418(P8);
end;
end.

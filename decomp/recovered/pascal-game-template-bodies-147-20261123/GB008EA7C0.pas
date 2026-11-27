unit GB008EA7C0;
interface
type
TCtl = class;
TNode = class
  Pad0: array[0..7] of Byte; FC: TObject; F10: string; F14: string;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TCtl;
  function dep_008959F8(const N: string): TNode;
  function dep_00896BAC(const N, D: string): string;
  function dep_00896B1C(const N: string; D: Single): Single;
end;
TSL = class
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  function Count: Integer; virtual;
end;
TCtl0 = class(TNode)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  procedure V27; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32; virtual;
  procedure V33; virtual;
  procedure V34; virtual;
  procedure V35; virtual;
  procedure V36; virtual;
  procedure V37; virtual;
  procedure V38; virtual;
  procedure V39; virtual;
  procedure V40; virtual;
  procedure V41; virtual;
  procedure V42; virtual;
  procedure V43; virtual;
  procedure V44; virtual;
  procedure V45; virtual;
  procedure V46; virtual;
  procedure V47; virtual;
  procedure V48; virtual;
  procedure V49; virtual;
  procedure V50; virtual;
  procedure V51; virtual;
end;
TCtl = class(TCtl0)
  procedure SetIdx(I: Integer); virtual;
  procedure dep_008DCEFC(const W: WideString);
  function dep_008DE714: TSL;
  procedure dep_0045391C(V: Integer);
end;
TC00894DBC = class end;
TC008D99C8 = class(TCtl) end;
TC008DA7E8 = class(TCtl) end;
TC0044D7B4 = class(TCtl) end;
TReg = class
  function dep_008E913C: TNode;
  function dep_008E906C: TNode;
  function dep_008E90B4: TNode;
end;
TC008EA7C0 = class
  Pad0: array[0..$368-5] of Byte; F368: TReg; F36C: Integer; F370: Boolean;
  function dep_008EDD50(const N: string): TCtl;
  function dep_008EA368(const S: string): WideString;
  procedure sub_008EA7C0(P1: TNode);
end;
function dep_0089A5D4(const S: string; D: Extended): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_0040BE30(const A, B: string): Boolean;
implementation
function TNode.dep_008959B0: Integer; begin Result := 0 end;
function TNode.dep_00895D5C(I: Integer): TCtl; begin Result := nil end;
function TNode.dep_008959F8(const N: string): TNode; begin Result := nil end;
function TNode.dep_00896BAC(const N, D: string): string; begin end;
function TNode.dep_00896B1C(const N: string; D: Single): Single; begin Result := 0 end;
procedure TSL.V0; begin end;
procedure TSL.V1; begin end;
procedure TSL.V2; begin end;
procedure TSL.V3; begin end;
procedure TSL.V4; begin end;
function TSL.Count: Integer; begin Result := 0 end;
procedure TCtl0.V0; begin end;
procedure TCtl0.V1; begin end;
procedure TCtl0.V2; begin end;
procedure TCtl0.V3; begin end;
procedure TCtl0.V4; begin end;
procedure TCtl0.V5; begin end;
procedure TCtl0.V6; begin end;
procedure TCtl0.V7; begin end;
procedure TCtl0.V8; begin end;
procedure TCtl0.V9; begin end;
procedure TCtl0.V10; begin end;
procedure TCtl0.V11; begin end;
procedure TCtl0.V12; begin end;
procedure TCtl0.V13; begin end;
procedure TCtl0.V14; begin end;
procedure TCtl0.V15; begin end;
procedure TCtl0.V16; begin end;
procedure TCtl0.V17; begin end;
procedure TCtl0.V18; begin end;
procedure TCtl0.V19; begin end;
procedure TCtl0.V20; begin end;
procedure TCtl0.V21; begin end;
procedure TCtl0.V22; begin end;
procedure TCtl0.V23; begin end;
procedure TCtl0.V24; begin end;
procedure TCtl0.V25; begin end;
procedure TCtl0.V26; begin end;
procedure TCtl0.V27; begin end;
procedure TCtl0.V28; begin end;
procedure TCtl0.V29; begin end;
procedure TCtl0.V30; begin end;
procedure TCtl0.V31; begin end;
procedure TCtl0.V32; begin end;
procedure TCtl0.V33; begin end;
procedure TCtl0.V34; begin end;
procedure TCtl0.V35; begin end;
procedure TCtl0.V36; begin end;
procedure TCtl0.V37; begin end;
procedure TCtl0.V38; begin end;
procedure TCtl0.V39; begin end;
procedure TCtl0.V40; begin end;
procedure TCtl0.V41; begin end;
procedure TCtl0.V42; begin end;
procedure TCtl0.V43; begin end;
procedure TCtl0.V44; begin end;
procedure TCtl0.V45; begin end;
procedure TCtl0.V46; begin end;
procedure TCtl0.V47; begin end;
procedure TCtl0.V48; begin end;
procedure TCtl0.V49; begin end;
procedure TCtl0.V50; begin end;
procedure TCtl0.V51; begin end;
procedure TCtl.SetIdx(I: Integer); begin end;
procedure TCtl.dep_008DCEFC(const W: WideString); begin end;
function TCtl.dep_008DE714: TSL; begin Result := nil end;
procedure TCtl.dep_0045391C(V: Integer); begin end;
function TReg.dep_008E913C: TNode; begin Result := nil end;
function TReg.dep_008E906C: TNode; begin Result := nil end;
function TReg.dep_008E90B4: TNode; begin Result := nil end;
function TC008EA7C0.dep_008EDD50(const N: string): TCtl; begin Result := nil end;
function TC008EA7C0.dep_008EA368(const S: string): WideString; begin end;
function dep_0089A5D4(const S: string; D: Extended): Single; begin Result := 0 end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0 end;
function dep_0040BE30(const A, B: string): Boolean; begin Result := False end;
procedure TC008EA7C0.sub_008EA7C0(P1: TNode);
label 1;
var Name, Value: string; I, J, Idx: Integer; Max, Min, V: Single; L, It: TNode; C: TCtl;
begin
  if P1 <> nil then
  for I := 0 to P1.dep_008959B0 - 1 do begin
    C := P1.dep_00895D5C(I);
    Name := C.F14;
    Value := C.F10;
    C := dep_008EDD50(Name);
    if (C <> nil) and (C.FC <> nil) and (C.FC is TC00894DBC) then begin
      if C is TC008D99C8 then begin
        C.dep_008DCEFC(dep_008EA368(Value));
        F370 := True;
      end else if C is TC008DA7E8 then begin
        Idx := -1;
        while False and (@J = nil) do ;
        L := TNode(C.FC).dep_008959F8('Values');
        if L <> nil then
          for J := 0 to L.dep_008959B0 - 1 do begin
            It := L.dep_00895D5C(J);
            if dep_0040BE30(Value, It.dep_00896BAC('value', '')) then begin Idx := J; goto 1 end;
          end;
      1:
        if Idx >= 0 then
          if C.dep_008DE714.Count > Idx then begin
            C.SetIdx(Idx);
            F370 := True;
          end;
      end else if C is TC0044D7B4 then begin
        Min := TNode(C.FC).dep_00896B1C('values.min', 0);
        Max := TNode(C.FC).dep_00896B1C('values.max', 100);
        V := dep_0089A5D4(Value, 0);
        C.dep_0045391C(dep_004A6A5C(100 * V / (Max - Min)));
        F370 := True;
      end;
    end else begin
      if (F368.dep_008E913C.dep_008959F8(Name) <> nil) and (F368.dep_008E913C.dep_008959F8(Name).dep_008959B0 = 0) then begin
        F368.dep_008E913C.dep_008959F8(Name).F10 := Value;
        F370 := True;
      end else if (F368.dep_008E906C.dep_008959F8(Name) <> nil) and (F368.dep_008E906C.dep_008959F8(Name).dep_008959B0 = 0) then begin
        F368.dep_008E906C.dep_008959F8(Name).F10 := Value;
        F370 := True;
      end else if (F368.dep_008E90B4.dep_008959F8(Name) <> nil) and (F368.dep_008E90B4.dep_008959F8(Name).dep_008959B0 = 0) then begin
        F368.dep_008E90B4.dep_008959F8(Name).F10 := Value;
        F370 := True;
      end;
    end;
  end;
end;

end.

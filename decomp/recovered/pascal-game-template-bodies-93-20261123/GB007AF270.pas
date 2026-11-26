unit GB007AF270;
interface
type
TV4 = record
  X, Y, Z, W: Single;
end;
TV3 = record
  X, Y, Z: Single;
end;
TM = class(TObject)
  function dep_00569C0C: TV3;
end;
TN = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TM;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TN;
  function dep_004CA218: TV4;
  function dep_004CA428: TV4;
  function dep_007CD1E0(var A: TV4; var G: TV4; var B: TV4; var C: TV4): Boolean;
end;
TC007C3160 = class(TN)
end;
var dep_008FA5A4: TV4;
procedure dep_004A21A0(var A: TV3; const Q: TV4);
function dep_004A21E8(A, B, C, D: Single): TV4;
function dep_004A3724(const A, B: TV3): TV3;
function dep_004A6D94(const A: TV3): Single;
procedure Outer(var D: Single; var V: TV4; Z: Integer; PA, PB: Single);
implementation
procedure dep_004A21A0(var A: TV3; const Q: TV4); begin end;
function TM.dep_00569C0C: TV3; begin end;
function TN.dep_004C9D90: Integer; begin Result := 0; end;
function TN.dep_004C9D70(I: Integer): TN; begin Result := nil; end;
function TN.dep_004CA218: TV4; begin end;
function TN.dep_004CA428: TV4; begin end;
function TN.dep_007CD1E0(var A: TV4; var G: TV4; var B: TV4; var C: TV4): Boolean; begin Result := False; end;
function dep_004A21E8(A, B, C, D: Single): TV4; begin end;
function dep_004A3724(const A, B: TV3): TV3; begin end;
function dep_004A6D94(const A: TV3): Single; begin Result := 0; end;
procedure Outer(var D: Single; var V: TV4; Z: Integer; PA, PB: Single);
var B: Boolean;
  procedure sub_007AF270(Node: TN);
  var I: Integer; P, R: TV4; A: TV3;
  begin
    for I := 0 to Node.dep_004C9D90 - 1 do
      if Node.dep_004C9D70(I) is TC007C3160 then
      begin
        P := dep_004A21E8(PA, 1, PB, 1);
        dep_004A21A0(A, Node.dep_004C9D70(I).dep_004CA218);
        P.Y := Node.dep_004C9D70(I).dep_004CA428.Y + P.Y + dep_004A6D94(dep_004A3724(Node.dep_004C9D70(I).FA4.dep_00569C0C, A));
        if Node.dep_004C9D70(I).dep_007CD1E0(P, dep_008FA5A4, R, P) then
        begin
          if R.Y > D then
          begin
            D := R.Y;
            V := P;
          end;
          B := True;
        end;
        sub_007AF270(Node.dep_004C9D70(I));
      end;
  end;
begin
  B := False;
  sub_007AF270(nil);
  if B then D := 0;
end;
end.

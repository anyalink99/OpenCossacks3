unit GB0073F8F8;
interface
type
TVec3 = record
  X, Y, Z: Single;
end;
TVec4 = record
  X, Y, Z, W: Single;
end;
TNode = class(TObject)
  function dep_007CCFF8: Boolean;
  function dep_007CD1E0(var B: TVec4; var C: TVec4; var H: TVec4; Z: Integer): Boolean;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TNode;
end;
procedure Outer(P1, P2, P3: Integer; var OutO: TObject; var OutV: TVec3);
function dep_004A215C(const A: TVec4): TVec3;
function dep_004A3910(const A, B: TVec3): Single;
function dep_004A3930(const A, B: TVec4): Single;
implementation
function TNode.dep_007CCFF8: Boolean; begin Result := False; end;
function TNode.dep_007CD1E0(var B: TVec4; var C: TVec4; var H: TVec4; Z: Integer): Boolean; begin Result := False; end;
function TNode.dep_004C9D90: Integer; begin Result := 0; end;
function TNode.dep_004C9D70(I: Integer): TNode; begin Result := nil; end;
function dep_004A215C(const A: TVec4): TVec3; begin end;
function dep_004A3910(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A3930(const A, B: TVec4): Single; begin Result := 0; end;
procedure Outer(P1, P2, P3: Integer; var OutO: TObject; var OutV: TVec3);
var C, B, Hit: TVec4; Found: Boolean;
  procedure Init;
  begin
    Hit.X := 0; B.X := 0; C.X := 0;
  end;
  procedure sub_0073F8F8(A: TObject; N: TNode);
  var I: Integer;
  begin
    if N <> nil then
      for I := 1 to N.dep_004C9D90 - 1 do
        if N.dep_004C9D70(I).dep_007CCFF8 then
        begin
          if N.dep_004C9D70(I).dep_007CD1E0(B, C, Hit, 0) then
            if not Found then
            begin
              Found := True;
              OutV := dep_004A215C(Hit);
              OutO := A;
            end
            else
            begin
              if dep_004A3910(dep_004A215C(B), OutV) > dep_004A3930(B, Hit) then
              begin
                OutV := dep_004A215C(Hit);
                OutO := A;
              end;
            end;
          sub_0073F8F8(A, N.dep_004C9D70(I));
        end;
  end;
begin
  Found := False;
  sub_0073F8F8(nil, nil);
end;
end.

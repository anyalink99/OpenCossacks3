unit GB007AEF44;
interface
type
TVec3 = record X, Y, Z: Single; end;
TObj = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
end;
TL330 = class(TObject)
  function dep_0078EBD0: Integer;
  function dep_0078E3A8(I: Integer): Integer;
end;
TF44 = class(TObject)
  function dep_00890D28: TVec3;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TF44;
  Pad1: array[0..$104-$48-1] of Byte;
  F104: Single;
  F108: Single;
  F10C: Single;
  F110: Single;
  Pad2: array[0..$2F0-$114-1] of Byte;
  F2F0: TObj;
  F2F4: TVec3;
  Pad3: array[0..$30C-$300-1] of Byte;
  F30C: TVec3;
  Pad4: array[0..$31C-$318-1] of Byte;
  F31C: Boolean;
  Pad5: array[0..$330-$31D-1] of Byte;
  F330: TL330;
  Pad6: array[0..$348-$334-1] of Byte;
  F348: Single;
  procedure dep_007A60B8(B: Boolean);
  procedure dep_007A5D44(B: Boolean);
  function dep_007AD3B8: TVec3;
  procedure sub_007AEF44(P: TObj);
end;
function dep_005103E0(const A, B: TVec3): Single;
function dep_004A2504(const A, B: TVec3): TVec3;
procedure dep_004A328C(var A: TVec3);
function dep_004A368C(const A: TVec3; S: Single): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
implementation
function TL330.dep_0078EBD0: Integer; begin Result := 0; end;
function TL330.dep_0078E3A8(I: Integer): Integer; begin Result := 0; end;
function TF44.dep_00890D28: TVec3; begin end;
procedure TX.dep_007A60B8(B: Boolean); begin end;
procedure TX.dep_007A5D44(B: Boolean); begin end;
function TX.dep_007AD3B8: TVec3; begin end;
function dep_005103E0(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var A: TVec3); begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
procedure TX.sub_007AEF44(P: TObj);
var D: Single; V, W: TVec3; H, I: Integer;
begin
  if P = F2F0 then Exit;
  if P <> nil then
  begin
    if F31C and (F330 <> nil) then
    begin
      H := P.FA8;
      for I := F330.dep_0078EBD0 - 1 downto 0 do
        if H = F330.dep_0078E3A8(I) then Exit;
    end;
    dep_007A60B8(False);
    dep_007A5D44(False);
  end;
  F2F0 := P;
  if F2F0 <> nil then
    F2F4 := F44.dep_00890D28;
  if F31C and (P = nil) then
  begin
    V := dep_007AD3B8;
    D := dep_005103E0(F30C, V);
    if D > 1E-6 then
    begin
      F104 := F30C.X;
      F108 := F30C.Z;
      W := dep_004A2504(V, F30C);
      W.Y := 0;
      dep_004A328C(W);
      V := dep_004A2338(V, dep_004A368C(W, F348));
      F10C := V.X;
      F110 := V.Z;
      dep_007A60B8(True);
    end;
  end;
end;
end.

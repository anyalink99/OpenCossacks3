unit GB00626A90;
interface
type
TV3 = array[0..2] of Single;
TPT = record deltaTime, newTime: Double; end;
TT = class(TObject)
  function dep_00872DBC: Single;
end;
TR = class(TObject)
  function dep_0080FFE0: Single;
end;
TG = class(TObject)
  function dep_007101F8(X, Z: Single): TR;
end;
TF44 = class(TObject)
  function dep_00890D28: TV3;
  procedure dep_00890D00(const V: TV3);
  procedure dep_00890C7C(const V: TV3);
end;
TOwn = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TF44;
  procedure dep_007CBA68(B: Boolean);
end;
TV00626A90 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TV3;
  F18: TV3;
  F24: Single;
  F28: Single;
  function dep_004CC5C8: TOwn;
  procedure sub_00626A90(const PT: TPT);
end;
var dep_008FC414: ^Pointer;
function dep_00872CE4: TT;
function dep_004A698C(S: Single): Integer;
function dep_004A69FC(S: Single): Single;
function dep_004A368C(const V: TV3; S: Single): TV3;
function dep_004A2338(const A, B: TV3): TV3;
function dep_004A27A4(const A, B: TV3; S: Single): TV3;
implementation
function TT.dep_00872DBC: Single; begin Result := 0; end;
function TR.dep_0080FFE0: Single; begin Result := 0; end;
function TG.dep_007101F8(X, Z: Single): TR; begin Result := nil; end;
function TF44.dep_00890D28: TV3; begin end;
procedure TF44.dep_00890D00(const V: TV3); begin end;
procedure TF44.dep_00890C7C(const V: TV3); begin end;
procedure TOwn.dep_007CBA68(B: Boolean); begin end;
function TV00626A90.dep_004CC5C8: TOwn; begin Result := nil; end;
function dep_00872CE4: TT; begin Result := nil; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
function dep_004A368C(const V: TV3; S: Single): TV3; begin end;
function dep_004A2338(const A, B: TV3): TV3; begin end;
function dep_004A27A4(const A, B: TV3; S: Single): TV3; begin end;
procedure TV00626A90.sub_00626A90(const PT: TPT);
var H, N: Single; V: TV3;
begin
  F24 := F24 + dep_00872CE4.dep_00872DBC * PT.deltaTime * F28;
  if F24 > 1 then begin
    N := dep_004A698C(F24) / F28;
    F24 := dep_004A69FC(F24);
    V := dep_004CC5C8.F44.dep_00890D28;
    V := dep_004A2338(V, dep_004A368C(FC, N));
    FC := dep_004A27A4(FC, F18, N);
    H := TG(dep_008FC414^).dep_007101F8(V[0], -V[2]).dep_0080FFE0;
    if V[1] < H then begin
      V[1] := H;
      dep_004CC5C8.F44.dep_00890D00(V);
      Free;
    end else begin
      dep_004CC5C8.F44.dep_00890C7C(V);
      dep_004CC5C8.dep_007CBA68(True);
    end;
  end;
end;
end.

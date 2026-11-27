unit GB007D3D98;
{$G+}
interface
uses GC007D3D98;
type
TW3 = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: Integer;
  Pad1: array[0..3] of Byte;
  FB4: Integer;
  procedure dep_007BFD90(P: TObject; N: Integer);
  procedure dep_007BFDCC(P: TObject; N: Integer);
end;
TW1 = class(TObject)
  Pad0: array[0..$AC-5] of Byte;
  FAC: TW3;
  procedure dep_007CA310(P: TObject);
  procedure dep_007CA4F8(N: Integer);
end;
TW4 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TW2 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Cardinal): TW4;
end;
TV007D3D98 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TW1;
  FC: TW2;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: Boolean;
  Pad2: array[0..$44-$1D-1] of Byte;
  F44: Cardinal;
  F48: Byte;
  Pad3: array[0..$68-$49-1] of Byte;
  F68: Pointer;
  Pad4: array[0..$74-$6C-1] of Byte;
  F74: Pointer;
  Pad5: array[0..$110-$78-1] of Byte;
  F110: Single;
  procedure dep_007D23CC(P: Pointer);
  function dep_007D1E2C: Cardinal;
  function dep_007D1E28: Cardinal;
  procedure dep_007D31D0;
  procedure dep_007D1AA0(B: Byte);
  function dep_007D3060: Integer;
  procedure dep_007D1D34(I: Integer);
  procedure dep_007D5B88(S: Single);
  procedure dep_007D2998;
  function dep_007D20D0: Integer;
  procedure sub_007D3D98;
end;
implementation
procedure TW3.dep_007BFD90(P: TObject; N: Integer); begin end;
procedure TW3.dep_007BFDCC(P: TObject; N: Integer); begin end;
procedure TW1.dep_007CA310(P: TObject); begin end;
procedure TW1.dep_007CA4F8(N: Integer); begin end;
function TW2.dep_0089DF30(I: Cardinal): TW4; begin Result := nil; end;
procedure TV007D3D98.dep_007D23CC(P: Pointer); begin end;
function TV007D3D98.dep_007D1E2C: Cardinal; begin Result := 0; end;
function TV007D3D98.dep_007D1E28: Cardinal; begin Result := 0; end;
procedure TV007D3D98.dep_007D31D0; begin end;
procedure TV007D3D98.dep_007D1AA0(B: Byte); begin end;
function TV007D3D98.dep_007D3060: Integer; begin Result := 0; end;
procedure TV007D3D98.dep_007D1D34(I: Integer); begin end;
procedure TV007D3D98.dep_007D5B88(S: Single); begin end;
procedure TV007D3D98.dep_007D2998; begin end;
function TV007D3D98.dep_007D20D0: Integer; begin Result := 0; end;
procedure TV007D3D98.sub_007D3D98;
var N: Integer; G: TW3;
begin
  if F1C then begin
    dep_007D23CC(nil);
    if F68 <> nil then F8.dep_007CA310(TObject(F68));
  end else begin
    case F48 of
      1: if (F44 = dep_007D1E2C) or (Int64(F44) >= FC.FC) then dep_007D31D0;
      3: if dep_007D1E2C = F44 then dep_007D1AA0(4);
      4: if dep_007D1E28 = F44 then dep_007D1AA0(3);
    end;
    if Int64(F44) >= FC.FC then Exit;
    begin
      N := FC.dep_0089DF30(F44).F10;
      dep_007D1D34(dep_007D3060);
      if (N > 0) and (F8.FAC <> nil) then begin
        G := F8.FAC;
        if N = G.FB4 then G.dep_007BFD90(F8, N);
        dep_007D5B88(F110);
        dep_007D2998;
        if N = G.FAC then begin
          if F74 <> nil then F8.dep_007CA4F8(dep_007D20D0);
          G.dep_007BFDCC(F8, N);
        end;
        dep_008FA508.F6C.dep_00733230(F8);
      end;
    end;
  end;
end;
end.

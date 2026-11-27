unit GB004ED658;
interface
{$G+}
uses GC004ED658;
type
TPrepEv = procedure(Sender: TObject; Target: Cardinal) of object;
TDC = class(TObject)
  procedure dep_004EB910(Target: Cardinal);
end;
TL004ED658 = class(TObject)
  Pad0: array[0..$1D-5] of Byte;
  F1D: Byte;
  F1E: Boolean;
  F1F: Byte;
  F20: Byte;
  F21: Byte;
  Pad1: array[0..$58-$22-1] of Byte;
  F58: Byte;
  Pad2: array[0..$70-$59-1] of Byte;
  FOnPrep: TPrepEv;
  Pad3: array[0..$DC-$78-1] of Byte;
  FDC: TDC;
  function dep_004ED24C: Boolean;
  function dep_004EBD6C: Boolean;
  procedure sub_004ED658(Target: Cardinal);
end;
procedure dep_004AFBDC(A, B: Cardinal); stdcall;
procedure dep_004AFBFC(A: Cardinal; B: Integer); stdcall;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall;
function dep_004A698C(V: Single): Integer;
var
  dep_008F5AAC: Byte;
  dep_008F5B48: array[0..3] of Integer;
  dep_008F5B58: array[0..3] of Integer;
  dep_008F5B68: array[0..3] of Integer;
  dep_008F5B78: array[0..3] of Integer;
  dep_008F5B88: array[0..3] of Integer;
  dep_008F5B98: array[0..3] of Integer;
  dep_008F5BA8: array[0..1] of Integer;
  dep_008F5BB0: array[0..4] of Integer;
  dep_008F5BC4: array[0..7] of Integer;
implementation
procedure dep_004AFBDC(A, B: Cardinal); stdcall; begin end;
procedure dep_004AFBFC(A: Cardinal; B: Integer); stdcall; begin end;
procedure dep_004AFC4C(T, P: Cardinal; V: Integer); stdcall; begin end;
function dep_004A698C(V: Single): Integer; begin Result := 0; end;
procedure TDC.dep_004EB910(Target: Cardinal); begin end;
function TL004ED658.dep_004ED24C: Boolean; begin Result := False; end;
function TL004ED658.dep_004EBD6C: Boolean; begin Result := False; end;
procedure TL004ED658.sub_004ED658(Target: Cardinal);
var
  I: Integer;
begin
  if Assigned(FOnPrep) then
    FOnPrep(Self, Target)
  else
  begin
    dep_004AFBDC($C50, $1102);
    dep_004AFBFC($CF5, 4);
    dep_004AFBFC($CF2, 0);
    dep_004AFBFC($CF3, 0);
    dep_004AFBFC($CF4, 0);
    if dep_004ED24C then
    begin
      dep_004AFC4C(Target, $2802, $812F);
      dep_004AFC4C(Target, $2803, $812F);
      if dep_00901B76 and (F1F = 13) then
      begin
        dep_004AFC4C(Target, $2801, dep_008F5BB0[F20]);
        dep_004AFC4C(Target, $2800, dep_008F5BA8[F21]);
      end
      else
      begin
        dep_004AFC4C(Target, $2801, $2600);
        dep_004AFC4C(Target, $2800, $2600);
      end;
    end
    else
    begin
      if dep_00901B4C and F1E then
      begin
        dep_004AFC4C(Target, $2802, dep_008F5B68[F1D]);
        dep_004AFC4C(Target, $2803, dep_008F5B78[F1D]);
      end
      else if dep_00901B06 or dep_00901BA9 then
      begin
        dep_004AFC4C(Target, $2802, dep_008F5B48[F1D]);
        dep_004AFC4C(Target, $2803, dep_008F5B58[F1D]);
      end
      else
      begin
        dep_004AFC4C(Target, $2802, dep_008F5B88[F1D]);
        dep_004AFC4C(Target, $2803, dep_008F5B98[F1D]);
      end;
      dep_004AFC4C(Target, $2801, dep_008F5BB0[F20]);
      dep_004AFC4C(Target, $2800, dep_008F5BA8[F21]);
      if dep_00901BAD and (dep_008F4C8C > 0) then
      begin
        if (dep_008F5AAC = 0) and (F58 <> 0) then
        begin
          I := dep_008F5BC4[F58];
          if I <= dep_008F4C8C then
            dep_004AFC4C(Target, $84FE, I)
          else
            dep_004AFC4C(Target, $84FE, dep_004A698C(dep_008F4C8C));
        end
        else if dep_008F5AAC <> 0 then
        begin
          if (F1F = 5) and (dep_008F5BC4[F58] <= dep_008F4C8C) then
            dep_004AFC4C(Target, $84FE, dep_008F5BC4[F58])
          else
          begin
            I := dep_008F5BC4[dep_008F5AAC];
            if I <= dep_008F4C8C then
              dep_004AFC4C(Target, $84FE, I)
            else
              dep_004AFC4C(Target, $84FE, dep_004A698C(dep_008F4C8C));
          end;
        end;
      end;
      if dep_004EBD6C then
        FDC.dep_004EB910(Target);
    end;
  end;
end;
end.

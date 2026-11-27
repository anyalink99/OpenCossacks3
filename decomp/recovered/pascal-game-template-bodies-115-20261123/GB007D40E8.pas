unit GB007D40E8;
{$G+}
interface
uses GC007D40E8;
type
TObjD = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
end;
TObjA = class(TObject)
  Pad0: array[0..$F0-5] of Byte;
  FF0: Integer;
end;
TObjE = class(TObject)
  function dep_00890D28: TVec3;
end;
TF8 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TObjE;
  Pad1: array[0..$A4-$48-1] of Byte;
  FA4: TObjA;
  function dep_007CC45C: TVec3;
end;
TObjB = class(TObject)
  F4: Integer;
  Pad0: array[0..$C-9] of Byte;
  FC: Single;
  Pad1: array[0..$24-$10-1] of Byte;
  F24, F28: Single;
  function dep_00872268: TObjB;
  function dep_0087223C: TObjB;
  function dep_00871FA8(X: TF8): Integer;
  function dep_00871FD8(X: TF8): Integer;
  function dep_00872008(X: TF8): Integer;
  function dep_00871EE8(X: TF8): Integer;
  function dep_00871F18(X: TF8): Integer;
  function dep_00871F48(X: TF8): Integer;
  function dep_00871F78(X: TF8): Integer;
end;
TObjC = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Integer;
  F20: Boolean;
  function dep_00872914(X: TF8): Integer;
  function dep_00872944(X: TF8): Integer;
  function dep_008729D4(X: TF8): Integer;
  function dep_00872A04(X: TF8): Integer;
  function dep_008729A4(X: TF8): Integer;
  function dep_00872974(X: TF8): Integer;
  function dep_008728B4(X: TF8): Integer;
  function dep_00872130(I: Integer): TObjD;
end;
TV = class(TObject)
  F4: Integer;
  F8: TF8;
  Pad0: array[0..$20-$C-1] of Byte;
  F20: TVec3;
  Pad1: array[0..$30-$2C-1] of Byte;
  F30: Single;
  Pad2: array[0..$3C-$34-1] of Byte;
  F3C: Single;
  Pad3: array[0..$EC-$40-1] of Byte;
  FEC: TObjC;
  FF0, FF4: Single;
  Pad4: array[0..$FC-$F8-1] of Byte;
  FFC, FFD, FFE, FFF: Byte;
  F100, F104: TObjB;
  F108: Byte;
  Pad5: array[0..$10C-$109-1] of Byte;
  F10C: Single;
  Pad6: array[0..$115-$110-1] of Byte;
  F115: Byte;
  procedure dep_007D5AF0(S: Single);
  procedure dep_007D1F00(N: Integer; B: Byte);
  procedure dep_007D3F00;
  procedure M(var Done: Boolean);
end;
function dep_004A2520(const A, B: TVec3): TVec3;
procedure dep_004A328C(var V: TVec3);
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(X, A, B: Single): Single;
function dep_004A67B8(X: Single): Extended;
function dep_004A2A60(const A, B: TVec3): TVec3;
implementation
function TObjE.dep_00890D28: TVec3; begin end;
function TF8.dep_007CC45C: TVec3; begin end;
function TObjB.dep_00872268: TObjB; begin Result := nil; end;
function TObjB.dep_0087223C: TObjB; begin Result := nil; end;
function TObjB.dep_00871FA8(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00871FD8(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00872008(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00871EE8(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00871F18(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00871F48(X: TF8): Integer; begin Result := 0; end;
function TObjB.dep_00871F78(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_00872914(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_00872944(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_008729D4(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_00872A04(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_008729A4(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_00872974(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_008728B4(X: TF8): Integer; begin Result := 0; end;
function TObjC.dep_00872130(I: Integer): TObjD; begin Result := nil; end;
procedure TV.dep_007D5AF0(S: Single); begin end;
procedure TV.dep_007D1F00(N: Integer; B: Byte); begin end;
procedure TV.dep_007D3F00; begin end;
function dep_004A2520(const A, B: TVec3): TVec3; begin end;
procedure dep_004A328C(var V: TVec3); begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A6E64(X, A, B: Single): Single; begin Result := 0; end;
function dep_004A67B8(X: Single): Extended; begin Result := 0; end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
procedure TV.M(var Done: Boolean);
var S: Single; V4, V10: TVec3; N: Integer; R: TObjB;
begin
  Done := False;
  if FEC <> nil then
  begin
    if FFC = 5 then
    begin
      if FFE = 5 then
      begin
        if F10C <> F30 then
          if F104 = nil then dep_007D5AF0(F30)
          else if FF0 >= FEC.F18 then
          begin
            if F104.FC > F30 then
            begin
              R := F104.dep_00872268;
              if R = F104 then F10C := F30 else F10C := F104.FC;
              F104 := R;
            end
            else if F104.F28 <= F30 then
            begin
              R := F104.dep_0087223C;
              if R = F104 then F10C := F30 else F10C := F104.FC;
              F104 := R;
            end
            else F10C := F30;
          end;
        Done := True;
        FFD := 1;
        N := -1;
        if FF4 < dep_008F5CC4 then
        begin
          N := F104.dep_00871FA8(F8);
          FFD := 2;
          FFE := 0;
        end
        else if F104.F24 > dep_008F5CC4 then
        begin
          V4 := dep_004A2520(F20, F8.F44.dep_00890D28);
          V4.Y := 0;
          V10 := F8.dep_007CC45C;
          V10.Y := 0;
          dep_004A328C(V10);
          if dep_0050FD4C(V4, dep_008F4A98) then V4 := V10;
          S := dep_004A6E64(dep_004A3528(V4, V10), -1, 1);
          if dep_004A67B8(S) > F104.F24 * dep_008F4BE0 then
          begin
            if dep_004A2A60(V4, V10).Y < 0 then N := F104.dep_00871FD8(F8)
            else N := F104.dep_00872008(F8);
          end;
        end;
        if N < 0 then
          if (F100 = F104) or (F100 = nil) then N := F104.dep_00871EE8(F8)
          else if F100.F4 <> F104.F4 then N := F104.dep_00871EE8(F8)
          else if F100.FC > F104.FC then N := F100.dep_00871F18(F8)
          else N := F100.dep_00871F48(F8);
        F100 := F104;
        if (N >= 0) and (N <> F8.FA4.FF0) then dep_007D1F00(N, FFF);
        Exit;
      end
      else
      begin
        F108 := 1;
        if FFD = 1 then
        begin
          N := F104.dep_00871FA8(F8);
          if N <> F8.FA4.FF0 then
          begin
            Done := True;
            FFD := 2;
            FFE := 0;
            F100 := F104;
            if N >= 0 then dep_007D1F00(N, FFF);
            Exit;
          end;
        end;
        FFD := 0;
        FFC := 0;
      end;
    end
    else if FFC in [6, 7] then
    begin
      if FFE in [6, 7] then
      begin
        Done := True;
        FFD := 1;
        FFC := FFE;
        if FFC = 6 then N := FEC.dep_00872914(F8)
        else N := FEC.dep_00872944(F8);
        F100 := F104;
        if (N >= 0) and (N <> F8.FA4.FF0) then dep_007D1F00(N, FFF);
        Exit;
      end
      else
      begin
        FFD := 0;
        FFC := 0;
      end;
    end
    else if FFC in [1..4] then
    begin
      Done := True;
      if FFE in [1..4] then
      begin
        if F10C <> F30 then dep_007D5AF0(F30);
        Done := True;
        FFC := FFE;
        FFD := 1;
        if FF4 > F3C then
          case FFC of
            1: N := FEC.dep_008729D4(F8);
            2: N := FEC.dep_00872A04(F8);
            4: N := FEC.dep_008729A4(F8);
          else N := FEC.dep_00872974(F8);
          end
        else N := FEC.dep_008728B4(F8);
        if (N >= 0) and (N <> F8.FA4.FF0) then dep_007D1F00(N, FFF);
        F100 := F104;
        Exit;
      end
      else
      begin
        FFD := 0;
        FFC := 0;
      end;
    end;
    if FFC = 0 then
    begin
      F108 := 1;
      if FFE = 5 then
      begin
        Done := True;
        FFD := 0;
        FFC := 5;
        F115 := 0;
        if FEC.F20 then dep_007D5AF0(FEC.dep_00872130(0).FC)
        else dep_007D5AF0(F30);
        N := F104.dep_00871F78(F8);
        N := N;
        F100 := F104;
        if (N >= 0) and (N <> F8.FA4.FF0) then dep_007D1F00(N, FFF);
        Exit;
      end;
      if FFE in [6, 7] then
      begin
        FFD := 0;
        FFC := FFE;
        M(Done);
        Exit;
      end;
      if FFE in [1..4] then
      begin
        FFD := 0;
        FFC := FFE;
        M(Done);
        Exit;
      end;
      if FFE = 0 then
      begin
        dep_007D3F00;
        if FFE <> 0 then M(Done);
      end;
    end;
  end;
end;
end.

unit GB0078A580;
interface
type
TR8 = record A, B: Single; end;
TItem = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..199] of Byte;
  FD8: Integer;
  Pad2: array[0..119] of Byte;
  F154: Integer;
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
  function dep_007B1F4C: Integer;
  function dep_007B2568: Integer;
  function dep_007B257C(I: Integer): TItem;
  function dep_007B25AC(I: Integer): Single;
  function dep_007BEB14(X: TItem): Single;
  procedure dep_0089DD90(X: TItem);
  function dep_0089DF30(I: Integer): TItem;
  function dep_0089DF38(X: TItem): Integer;
end;
TLC = TItem;
TL30 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TItem;
end;
TF4 = class(TObject)
  Pad0: array[0..123] of Byte;
  F80: TR8;
end;
TF8 = class(TObject)
  F4: TF4;
  Pad0: array[0..39] of Byte;
  F30: TL30;
end;
TG = class(TObject)
  F4: Integer;
  F8: TLC;
end;
TV0078A580 = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TLC;
  function dep_0078A03C(P: Integer): TG;
  procedure M(P: Integer);
end;
implementation
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
function TItem.dep_007B2568: Integer; begin Result := 0; end;
function TItem.dep_007B257C(I: Integer): TItem; begin Result := nil; end;
function TItem.dep_007B25AC(I: Integer): Single; begin Result := 0; end;
function TItem.dep_007BEB14(X: TItem): Single; begin Result := 0; end;
procedure TItem.V0; begin end;
procedure TItem.V1; begin end;
procedure TItem.V2; begin end;
procedure TItem.V3; begin end;
procedure TItem.V4; begin end;
procedure TItem.V5; begin end;
procedure TItem.V6; begin end;
procedure TItem.V7; begin end;
procedure TItem.V8; begin end;
procedure TItem.V9; begin end;
procedure TItem.V10; begin end;
procedure TItem.V11; begin end;
procedure TItem.V12; begin end;
procedure TItem.V13; begin end;
procedure TItem.V14; begin end;
procedure TItem.V15; begin end;
procedure TItem.V16; begin end;
procedure TItem.V17; begin end;
procedure TItem.V18; begin end;
procedure TItem.dep_0089DD90(X: TItem); begin end;
function TItem.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TItem.dep_0089DF38(X: TItem): Integer; begin Result := 0; end;
function TL30.dep_00425DDC: Integer; begin Result := 0; end;
function TL30.dep_007C00F0(I: Integer): TItem; begin Result := nil; end;
function TV0078A580.dep_0078A03C(P: Integer): TG; begin Result := nil; end;
procedure TV0078A580.M(P: Integer);
var N: TItem; I, J: Integer; Best: Single; RA, RB: Single; S: TItem; Again, Found, Changed: Boolean; G: TG;
  K: Integer;
begin
  RA := F8.F4.F80.A;
  RB := F8.F4.F80.B;
  G := dep_0078A03C(P);
  Again := True;
  for I := 0 to F8.F30.dep_00425DDC - 1 do
    if (F8.F30.dep_007C00F0(I).dep_007B1F4C > 0) and (F8.F30.dep_007C00F0(I).FD8 = -1) then
    begin
      F8.F30.dep_007C00F0(I).FD8 := 0;
      Break;
    end;
  while Again do
  begin
    FC.V18;
    S := nil;
    for I := 0 to F8.F30.dep_00425DDC - 1 do
      if (F8.F30.dep_007C00F0(I).dep_007B1F4C > 0) and (F8.F30.dep_007C00F0(I).FD8 = 0) then
      begin
        FC.dep_0089DD90(F8.F30.dep_007C00F0(I));
        S := F8.F30.dep_007C00F0(I);
        Break;
      end;
    if (S = nil) or (FC.FC = 0) then Break;
    Best := RA;
    for I := 0 to S.dep_007B2568 - 1 do
    begin
      N := S.dep_007B257C(I);
      if (N.FD8 = -1) and (S.dep_007B25AC(I) < Best) then
      begin
        N.FD8 := 0;
        FC.dep_0089DD90(N);
      end;
    end;
    S.FD8 := 1;
    for I := 0 to FC.FC - 1 do
      for J := 0 to I - 1 do
        if FC.dep_0089DF30(I).dep_007BEB14(FC.dep_0089DF30(J)) * RB > Best then
          Best := FC.dep_0089DF30(I).dep_007BEB14(FC.dep_0089DF30(J)) * RB;
    Found := False;
    for I := 0 to FC.FC - 1 do
      if FC.dep_0089DF30(I).FD8 = 0 then
      begin
        Found := True;
        Break;
      end;
    while Found do
    begin
      for I := 0 to FC.FC - 1 do
        if FC.dep_0089DF30(I).FD8 = 0 then
        begin
          S := FC.dep_0089DF30(I);
          Changed := False;
          for J := 0 to S.dep_007B2568 - 1 do
          begin
            N := S.dep_007B257C(J);
            N := N;
            if (N.FD8 = -1) and (S.dep_007B25AC(J) < Best) then
            begin
              for K := 0 to FC.FC - 1 do
                if N.dep_007BEB14(FC.dep_0089DF30(K)) * RB > Best then
                begin
                  Best := N.dep_007BEB14(FC.dep_0089DF30(K)) * RB;
                  Changed := True;
                end;
              FC.dep_0089DD90(N);
              N.FD8 := 0;
            end;
          end;
          S.FD8 := 1;
          if Changed then
            for J := 0 to FC.FC - 1 do
            begin
              N := FC.dep_0089DF30(J);
              if N.FD8 = 1 then
                for K := 0 to F8.F30.dep_00425DDC - 1 do
                  if (F8.F30.dep_007C00F0(K).FD8 = -1) and (N.dep_007BEB14(F8.F30.dep_007C00F0(K)) < Best) then
                  begin
                    F8.F30.dep_007C00F0(K).FD8 := 0;
                    FC.dep_0089DD90(F8.F30.dep_007C00F0(K));
                    if N.dep_007BEB14(F8.F30.dep_007C00F0(K)) * RB > Best then
                      Best := N.dep_007BEB14(F8.F30.dep_007C00F0(K)) * RB;
                  end;
            end;
        end;
      Found := False;
      for I := 0 to FC.FC - 1 do
        if FC.dep_0089DF30(I).FD8 = 0 then
        begin
          Found := True;
          Break;
        end;
    end;
    with G.F8 do
    if FC < Self.FC.FC then
    begin
      V18;
      for I := 0 to Self.FC.FC - 1 do
        G.F8.dep_0089DD90(Self.FC.dep_0089DF30(I));
    end;
    Again := False;
    for I := 0 to F8.F30.dep_00425DDC - 1 do
      if F8.F30.dep_007C00F0(I).FD8 = 0 then
      begin
        Again := True;
        Break;
      end;
  end;
  FC.V18;
  for I := 0 to F8.F30.dep_00425DDC - 1 do
    if G.F8.dep_0089DF38(F8.F30.dep_007C00F0(I)) > -1 then
    begin
      F8.F30.dep_007C00F0(I).FD8 := -2;
      F8.F30.dep_007C00F0(I).F154 := P;
    end;
end;
end.

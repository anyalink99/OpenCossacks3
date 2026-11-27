unit GB0078AD9C;
interface
type
TItem = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: Integer;
  function dep_007B1F4C: Integer;
  function dep_007B2568: Integer;
  function dep_007B257C(I: Integer): TItem;
  function dep_007B25AC(I: Integer): Single;
  function dep_007BEB14(O: TItem): Single;
end;
TLst = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  procedure v11; virtual; abstract;
  procedure v12; virtual; abstract;
  procedure v13; virtual; abstract;
  procedure v14; virtual; abstract;
  procedure v15; virtual; abstract;
  procedure v16; virtual; abstract;
  procedure v17; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure dep_0089DD90(O: TItem);
  function dep_0089DF30(I: Integer): TItem;
  function dep_0089DF38(O: TItem): Integer;
end;
TL18 = class(TObject)
  function dep_007B2288: Integer;
  function dep_007B229C(I: Integer): TItem;
end;
TL20 = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TLst;
end;
TF30 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007C00F0(I: Integer): TL18;
end;
TF4 = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: Single;
  F84: Single;
end;
TF8 = class(TObject)
  F4: TF4;
  Pad0: array[0..$30-$8-1] of Byte;
  F30: TF30;
end;
TX = class(TObject)
  F4: Integer;
  F8: TF8;
  FC: TLst;
  function dep_0078A03C(P: Integer): TL20;
  procedure sub_0078AD9C(P: Integer);
end;
implementation
function TItem.dep_007B1F4C: Integer; begin Result := 0; end;
function TItem.dep_007B2568: Integer; begin Result := 0; end;
function TItem.dep_007B257C(I: Integer): TItem; begin Result := nil; end;
function TItem.dep_007B25AC(I: Integer): Single; begin Result := 0; end;
function TItem.dep_007BEB14(O: TItem): Single; begin Result := 0; end;
procedure TLst.dep_0089DD90(O: TItem); begin end;
function TLst.dep_0089DF30(I: Integer): TItem; begin Result := nil; end;
function TLst.dep_0089DF38(O: TItem): Integer; begin Result := 0; end;
function TL18.dep_007B2288: Integer; begin Result := 0; end;
function TL18.dep_007B229C(I: Integer): TItem; begin Result := nil; end;
function TF30.dep_00425DDC: Integer; begin Result := 0; end;
function TF30.dep_007C00F0(I: Integer): TL18; begin Result := nil; end;
function TX.dep_0078A03C(P: Integer): TL20; begin Result := nil; end;
procedure TX.sub_0078AD9C(P: Integer);
var I, J: Integer; L8, LC, L10: Single; L14: TItem; L18: TL18; L1C: Boolean; L20: TL20;
  B: Boolean; O: TItem; K: Integer;
begin
  LC := F8.F4.F80;
  L10 := F8.F4.F84;
  L20 := dep_0078A03C(P);
  L18 := nil;
  if F8.F30.dep_00425DDC > 0 then L18 := F8.F30.dep_007C00F0(0);
  if L18 = nil then Exit;
  B := True;
  for I := 0 to L18.dep_007B2288 - 1 do
    if (L18.dep_007B229C(I).dep_007B1F4C > 0) and (L18.dep_007B229C(I).FD8 = -1) then begin
      L18.dep_007B229C(I).FD8 := 0;
      Break;
    end;
  while B do begin
    FC.V18;
    L14 := nil;
    for I := 0 to L18.dep_007B2288 - 1 do
      if (L18.dep_007B229C(I).dep_007B1F4C > 0) and (L18.dep_007B229C(I).FD8 = 0) then begin
        FC.dep_0089DD90(L18.dep_007B229C(I));
        L14 := L18.dep_007B229C(I);
        Break;
      end;
    if (L14 = nil) or (FC.FC = 0) then Break;
    L8 := LC;
    for I := 0 to L14.dep_007B2568 - 1 do begin
      O := L14.dep_007B257C(I);
      if (O.FD8 = -1) and (L14.dep_007B25AC(I) < L8) then begin
        O.FD8 := 0;
        FC.dep_0089DD90(O);
      end;
    end;
    L14.FD8 := 1;
    for I := 0 to FC.FC - 1 do
      for J := 0 to I - 1 do
        if FC.dep_0089DF30(I).dep_007BEB14(FC.dep_0089DF30(J)) * L10 > L8 then
          L8 := FC.dep_0089DF30(I).dep_007BEB14(FC.dep_0089DF30(J)) * L10;
    B := False;
    for I := 0 to FC.FC - 1 do
      if FC.dep_0089DF30(I).FD8 = 0 then begin
        B := True;
        Break;
      end;
    while B do begin
      for I := 0 to FC.FC - 1 do
        if FC.dep_0089DF30(I).FD8 = 0 then begin
          L14 := FC.dep_0089DF30(I);
          L1C := False;
          for J := 0 to L14.dep_007B2568 - 1 do begin
            O := L14.dep_007B257C(J);
            Self := Self;
            if (O.FD8 = -1) and (L14.dep_007B25AC(J) < L8) then begin
              for K := 0 to FC.FC - 1 do
                if O.dep_007BEB14(FC.dep_0089DF30(K)) * L10 > L8 then begin
                  L8 := O.dep_007BEB14(FC.dep_0089DF30(K)) * L10;
                  L1C := True;
                end;
              FC.dep_0089DD90(O);
              O.FD8 := 0;
            end;
          end;
          L14.FD8 := 1;
          if L1C then
            for J := 0 to FC.FC - 1 do begin
              O := FC.dep_0089DF30(J);
              if O.FD8 = 1 then
                for K := 0 to O.dep_007B2568 - 1 do
                  if (O.dep_007B257C(K).FD8 = -1) and (O.dep_007B25AC(K) < L8) then begin
                    O.dep_007B257C(K).FD8 := 0;
                    FC.dep_0089DD90(O.dep_007B257C(K));
                    if O.dep_007BEB14(O.dep_007B257C(K)) * L10 > L8 then
                      L8 := O.dep_007BEB14(O.dep_007B257C(K)) * L10;
                  end;
            end;
        end;
      B := False;
      for I := 0 to FC.FC - 1 do
        if FC.dep_0089DF30(I).FD8 = 0 then begin
          B := True;
          Break;
        end;
    end;
    if L20.F8.FC < FC.FC then begin
      L20.F8.V18;
      for I := 0 to FC.FC - 1 do L20.F8.dep_0089DD90(FC.dep_0089DF30(I));
    end;
    B := False;
    for I := 0 to L18.dep_007B2288 - 1 do
      if L18.dep_007B229C(I).FD8 = 0 then begin
        B := True;
        Break;
      end;
  end;
  FC.V18;
  for I := 0 to L18.dep_007B2288 - 1 do
    if L20.F8.dep_0089DF38(L18.dep_007B229C(I)) > -1 then
      L18.dep_007B229C(I).FD8 := -2;
end;
end.

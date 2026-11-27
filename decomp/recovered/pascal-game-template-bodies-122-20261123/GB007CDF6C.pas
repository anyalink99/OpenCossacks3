unit GB007CDF6C;
interface
uses GC007CDF6C;
type
TFAC = class(TObject)
  Pad0: array[0..$19C-5] of Byte;
  F19C: Integer;
end;
TFCC = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Boolean;
end;
TX = class;
TF1C = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: string;
  Pad1: array[0..$85-$3C-1] of Byte;
  F85: Boolean;
  Pad2: array[0..$A5-$86-1] of Byte;
  FA5: Byte;
  Pad3: array[0..$A8-$A6-1] of Byte;
  FA8: Single;
  FAC: Boolean;
  FAD: Boolean;
  FAE: Byte;
  Pad4: Byte;
  FB0: Single;
  FB4: Boolean;
  FB5: Byte;
  Pad5: array[0..$B8-$B6-1] of Byte;
  FB8: Single;
  FBC: Boolean;
  procedure dep_0083DF44(X: TX);
end;
TFC8 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TF1C;
end;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  FAC: TFAC;
  Pad1: array[0..$B4-$B0-1] of Byte;
  FB4: TX;
  Pad2: array[0..$C8-$B8-1] of Byte;
  FC8: TFC8;
  FCC: TFCC;
  Pad3: array[0..$154-$D0-1] of Byte;
  F154: Integer;
  F158: Integer;
  Pad4: array[0..$168-$15C-1] of Byte;
  F168: Integer;
  F16C: Integer;
  function dep_007CCFF8: Boolean;
  function dep_007CD02C: Boolean;
  function dep_007CC808(P: TX; S: Single): Byte;
  procedure sub_007CDF6C(P1: Integer; P2: TX);
end;
function dep_0078EB78(A, B: Integer): Boolean;
function dep_0078EBD8(A, B: Integer): Boolean;
implementation
function dep_0078EB78(A, B: Integer): Boolean; begin Result := False; end;
function dep_0078EBD8(A, B: Integer): Boolean; begin Result := False; end;
procedure TF1C.dep_0083DF44(X: TX); begin end;
function TX.dep_007CCFF8: Boolean; begin Result := False; end;
function TX.dep_007CD02C: Boolean; begin Result := False; end;
function TX.dep_007CC808(P: TX; S: Single): Byte; begin Result := 0; end;
procedure TX.sub_007CDF6C(P1: Integer; P2: TX);
var
  Q: TX;
begin
  F168 := -1;
  F16C := -1;
  with TX(P2) do
  begin
    F168 := -1;
    F16C := -1;
  end;
  if dep_007CCFF8 then
  begin
    Q := P2;
    if not Q.dep_007CCFF8 and (Q.F154 > 0) then
      Dec(Q.F154);
  end
  else if P2.dep_007CCFF8 and (F154 > 0) then
    Dec(F154);
  if dep_007CD02C then
  begin
    Q := P2;
    if not Q.dep_007CD02C and (Q.F158 > 0) then
      begin
        Dec(Q.F158);
        if (P2.FAC <> nil) and Self.FC8.F1C.F85 then
          Dec(P2.FAC.F19C);
      end;
  end
  else if P2.dep_007CD02C and (F158 > 0) then
  begin
    Dec(F158);
    if (FAC <> nil) and P2.FC8.F1C.F85 then
      Dec(FAC.F19C);
  end;
  with FC8.F1C do
  begin
    if F38 = dep_008F27E8 then Exit;
    Self.FB4 := P2;
    if FA5 <> 4 then
      if (Self.FA8 = P2.FA8) or dep_0078EB78(Self.FA8, P2.FA8) then
      begin
        if FAD and P2.FCC.F48 then Exit;
        if FAC then
        begin
          dep_0083DF44(Self);
          Exit;
        end;
    case FA5 of
      5: dep_0083DF44(Self);
      0: if Self.dep_007CC808(P2, FA8) = 0 then dep_0083DF44(Self);
      1: if Self.dep_007CC808(P2, FA8) = 1 then dep_0083DF44(Self);
      2: if Self.dep_007CC808(P2, FA8) = 2 then dep_0083DF44(Self);
      3: if Self.dep_007CC808(P2, FA8) = 3 then dep_0083DF44(Self);
    end;
        Exit;
      end;
    if FAE <> 4 then
      if (P2.FA8 <> Self.FA8) and dep_0078EBD8(TX(Self).FA8, TX(P2).FA8) then
      begin
        if FB4 and P2.FCC.F48 then Exit;
    case FAE of
      5: dep_0083DF44(Self);
      0: if Self.dep_007CC808(P2, FB0) = 0 then dep_0083DF44(Self);
      1: if Self.dep_007CC808(P2, FB0) = 1 then dep_0083DF44(Self);
      2: if Self.dep_007CC808(P2, FB0) = 2 then dep_0083DF44(Self);
      3: if Self.dep_007CC808(P2, FB0) = 3 then dep_0083DF44(Self);
    end;
        Exit;
      end;
    if FB5 <> 4 then
    begin
      if FBC and P2.FCC.F48 then Exit;
    case FB5 of
      5: dep_0083DF44(Self);
      0: if Self.dep_007CC808(P2, FB8) = 0 then dep_0083DF44(Self);
      1: if Self.dep_007CC808(P2, FB8) = 1 then dep_0083DF44(Self);
      2: if Self.dep_007CC808(P2, FB8) = 2 then dep_0083DF44(Self);
      3: if Self.dep_007CC808(P2, FB8) = 3 then dep_0083DF44(Self);
    end;
    end;
  end;
end;
end.

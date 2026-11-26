//53BA0C 158 sub_0053BA0C TX.sub_0053BA0C
unit GB0053BA0C;
interface
type
TRec = record A, B, C, D: Integer; end;
TX = class;
TP2 = class(TObject)
  procedure dep_0053C8E0(X: TX; V: Integer; var A, B, C: Integer; var D: TRec; E: Integer;
    const F: TRec; G, H, I, J: Integer; K, L: Boolean);
end;
TX = class(TObject)
  function dep_0053B874(P1, S8: Integer; var S9: Integer; S10, S11: Integer): Boolean;
  function sub_0053BA0C(P1: Integer; P2: TP2; const S1: TRec; S2, S3, S4, S5: Integer; S6, S7: Boolean;
    S8: Integer; var S9: Integer; S10, S11: Integer; var S12, S13, S14: Integer; var S15: TRec): Boolean;
end;
implementation
procedure TP2.dep_0053C8E0(X: TX; V: Integer; var A, B, C: Integer; var D: TRec; E: Integer;
    const F: TRec; G, H, I, J: Integer; K, L: Boolean); begin end;
function TX.dep_0053B874(P1, S8: Integer; var S9: Integer; S10, S11: Integer): Boolean; begin Result := False; end;
function TX.sub_0053BA0C(P1: Integer; P2: TP2; const S1: TRec; S2, S3, S4, S5: Integer; S6, S7: Boolean;
    S8: Integer; var S9: Integer; S10, S11: Integer; var S12, S13, S14: Integer; var S15: TRec): Boolean;
begin
  Result := dep_0053B874(P1, S8, S9, S10, S11);
  if Result and (P2 <> nil) then
    P2.dep_0053C8E0(Self, S9, S12, S13, S14, S15, 1, S1, S2, S3, S4, S5, S6, S7)
  else
  begin
    S12 := 0;
    S13 := 0;
    S14 := -1;
    S15 := S1;
  end;
end;
end.

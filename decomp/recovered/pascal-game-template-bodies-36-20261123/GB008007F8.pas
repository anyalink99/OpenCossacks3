unit GB008007F8;
interface
type
TW008007F8_0 = class;
TW008007F8_1 = class;
TW008007F8_2 = class;
TV008007F8 = class;
TW008007F8_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW008007F8_1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW008007F8_2;
end;
TW008007F8_2 = class(TObject)
  procedure dep_00890CA4(P0: Single; P1: Single; P2: Single);
end;
TV008007F8 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW008007F8_1;
  procedure sub_008007F8(A: TW008007F8_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
implementation
function TW008007F8_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW008007F8_2.dep_00890CA4(P0: Single; P1: Single; P2: Single);
begin end;
procedure TV008007F8.sub_008007F8(A: TW008007F8_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if not A.dep_0040BE30('Position') then Exit;
  F14.F44.dep_00890CA4(S0, S1, S2);
end;
end.

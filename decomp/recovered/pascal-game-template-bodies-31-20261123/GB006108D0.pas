unit GB006108D0;
interface
type
TW006108D0_0 = ^TW006108D0_0R;
TW006108D0_1 = ^TW006108D0_1R;
TW006108D0_2 = ^TW006108D0_2R;
TW006108D0_3 = ^TW006108D0_3R;
TW006108D0_4 = class;
TW006108D0_0R = record
  F0: Integer;
end;
TW006108D0_1R = record
  F0: Integer;
end;
TW006108D0_2R = record
  F0: Integer;
end;
TW006108D0_3R = record
  F0: Integer;
end;
TW006108D0_4 = class(TObject)

end;
procedure dep_00607A04(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer; P7: Integer; P8: Integer; P9: Integer; var P10; var P11; var P12; var P13);
procedure sub_006108D0(S0: TW006108D0_4; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer; S8: Integer; S9: Integer; S10: TW006108D0_0; S11: TW006108D0_1; S12: TW006108D0_2; S13: TW006108D0_3); stdcall;
implementation
procedure dep_00607A04(P0: TObject; P1: Integer; P2: Integer; P3: Integer; P4: Integer; P5: Integer; P6: Integer; P7: Integer; P8: Integer; P9: Integer; var P10; var P11; var P12; var P13);
begin end;
procedure sub_006108D0(S0: TW006108D0_4; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer; S8: Integer; S9: Integer; S10: TW006108D0_0; S11: TW006108D0_1; S12: TW006108D0_2; S13: TW006108D0_3); stdcall;
var L4: Integer; L8: Integer; LC: Integer; L10: Integer;
begin
  dep_00607A04(S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, L4, L8, LC, L10);
  S10.F0 := L4;
  S11.F0 := L8;
  S12.F0 := LC;
  S13.F0 := L10;
end;
end.

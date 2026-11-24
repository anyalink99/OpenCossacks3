unit GB008F069CI0;
interface
type
TV008F069C = class;
TW008F069C_1 = class;
TW008F069C_2 = class;
TW008F069C_3 = class;
TW008F069C_4 = class;
TV008F069C = class(TObject)
  Pad0: array[0..759] of Byte;
  F2FC: TW008F069C_1;
  procedure dep_00491BE0(P0: TObject);
  procedure sub_008F069C(A: TW008F069C_3);
end;
TW008F069C_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW008F069C_2;
  F74: Byte;
end;
TW008F069C_2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Boolean;
end;
TW008F069C_3 = class(TObject)
  F4: Integer;
  F8: TW008F069C_4;
end;
TW008F069C_4 = class(TObject)
  function dep_00473790: Integer;
end;
procedure dep_007172B0(P0: TObject; P1: TObject; var P2; P3: Integer);
implementation
procedure TV008F069C.dep_00491BE0(P0: TObject);
begin end;
function TW008F069C_4.dep_00473790: Integer;
begin Result := 0; end;
procedure dep_007172B0(P0: TObject; P1: TObject; var P2; P3: Integer);
begin end;
procedure TV008F069C.sub_008F069C(A: TW008F069C_3);
begin
  if ((F2FC) <> nil) and ((F2FC).F74 = 2) and ((F2FC).F70.F40) then begin
dep_007172B0((F2FC), Self, A.F4, A.F8.dep_00473790);
end else begin
dep_00491BE0(A);
end;
end;
end.

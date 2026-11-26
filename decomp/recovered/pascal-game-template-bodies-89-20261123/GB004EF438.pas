//@TS.sub_004EF438
unit GB004EF438;
interface
type
TB = class(TObject)
  Pad: array[0..$23-5] of Byte;
  F23: Boolean;
  procedure dep_004EC3E8;
end;
TA = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TB;
end;
TS = class(TObject)
  Pad: array[0..$2C-5] of Byte;
  F2C: TA;
  F30: TB;
  procedure sub_004EF438;
end;
implementation
procedure TB.dep_004EC3E8; begin end;
procedure TS.sub_004EF438;
begin
  if F2C <> nil then begin
    if not F2C.FC.F23 then F2C.FC.dep_004EC3E8;
  end else if (F30 <> nil) and not F30.F23 then
    F30.dep_004EC3E8;
end;
end.

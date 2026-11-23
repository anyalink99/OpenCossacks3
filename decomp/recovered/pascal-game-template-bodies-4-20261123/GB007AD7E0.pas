unit GB007AD7E0;
interface
type
TV007AD7E0 = class;
TW007AD7E0 = class;
TV007AD7E0 = class(TObject) Pad0: array[0..815] of Byte; FX: TW007AD7E0; procedure dep_007AC700; procedure dep_007ACAF4; procedure sub_007AD7E0; end;
TW007AD7E0 = class(TObject)  procedure dep_004A96C4; end;
implementation
procedure TV007AD7E0.dep_007AC700;
begin end;
procedure TV007AD7E0.dep_007ACAF4;
begin end;
procedure TW007AD7E0.dep_004A96C4;
begin end;
procedure TV007AD7E0.sub_007AD7E0;
begin FX.dep_004A96C4; dep_007AC700; dep_007ACAF4; end;
end.

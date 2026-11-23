unit GB007893C8;
interface
type
TV007893C8 = class;
TV007893C8 = class(TObject) Pad0: array[0..163] of Byte; FA8: Integer; FAC: Integer; FB0: Integer; FB4: Integer; FB8: Integer; FBC: Integer; FC0: Integer; FC4: Integer; procedure dep_00789438(P0: Integer); procedure sub_007893C8; end;
implementation
procedure TV007893C8.dep_00789438(P0: Integer);
begin end;
procedure TV007893C8.sub_007893C8;
begin dep_00789438(FA8); dep_00789438(FAC); dep_00789438(FB0); dep_00789438(FB4); dep_00789438(FB8); dep_00789438(FBC); dep_00789438(FC0); dep_00789438(FC4); end;
end.

unit GB00789650;
interface
type
TV00789650 = class;
TV00789650 = class(TObject) Pad0: array[0..163] of Byte; FA8: Integer; FAC: Integer; FB0: Integer; FB4: Integer; FB8: Integer; FBC: Integer; FC0: Integer; FC4: Integer; procedure dep_00788AFC(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788B3C(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788B7C(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788BBC(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788BFC(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788C3C(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788C7C(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure dep_00788CBC(P0: Integer; P1: Integer; P2: Integer; P3: Integer); procedure sub_00789650; end;
implementation
procedure TV00789650.dep_00788AFC(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788B3C(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788B7C(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788BBC(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788BFC(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788C3C(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788C7C(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.dep_00788CBC(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TV00789650.sub_00789650;
begin dep_00788AFC(FA8, 0, 0, 1); dep_00788B3C(FAC, 0, 0, 1); dep_00788B7C(FB0, 0, 0, 1); dep_00788BBC(FB4, 0, 0, 1); dep_00788BFC(FB8, 0, 0, 1); dep_00788C3C(FBC, 0, 0, 1); dep_00788C7C(FC0, 0, 0, 1); dep_00788CBC(FC4, 0, 0, 1); end;
end.

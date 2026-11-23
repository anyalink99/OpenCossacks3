unit GB004F2FA0;
interface
type
TP004F2FA0 = class(TObject) destructor Destroy; override; end;
TV004F2FA0 = class(TP004F2FA0) Pad0: array[0..163] of Byte; FA8: TObject; destructor Destroy; override; end;
implementation
destructor TP004F2FA0.Destroy;
begin end;
destructor TV004F2FA0.Destroy;
begin FA8.Free; inherited Destroy; end;
end.

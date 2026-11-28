unit GB0043FB00;
interface
type
TFindDialog = class(TObject)
  Pad0: array[0..123] of Byte;
  FFindHandle: Cardinal;
  procedure CloseDialog;
end;
function dep_00408CA4(H: Cardinal; Msg: Cardinal; W, L: Integer): LongBool; stdcall;
implementation
function dep_00408CA4(H: Cardinal; Msg: Cardinal; W, L: Integer): LongBool; stdcall; begin Result := False; end;
procedure TFindDialog.CloseDialog;
begin
  if FFindHandle <> 0 then dep_00408CA4(FFindHandle, $0010, 0, 0);
end;
end.

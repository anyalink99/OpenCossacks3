library EditorFileCtrl;

{ Unmodified library source; Keep
  calls the one routine that the editor links, the folder dialog. }

uses
  FileCtrl in '..\..\..\..\decomp\reference\delphi7\Source\Vcl\FileCtrl.pas';

function Keep(Index: Integer): Pointer; stdcall;
var
  Directory: string;
begin
  Result := nil;
  case Index of
    0: if FileCtrl.SelectDirectory('', '', Directory) then Result := Pointer(Directory);
  end;
end;

exports
  Keep;

begin
end.

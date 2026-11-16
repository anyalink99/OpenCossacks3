unit DsSourceFiles;
interface
uses Classes, SysUtils, RegExpr;
type
 TScriptSourceView = class
   Native04: array[0..$8B] of Byte;
   Source: AnsiString;
   CompiledProgram: Pointer;
   Files: TStrings;
   procedure AssignMergedSource(const Value: AnsiString);
   procedure ChangedNative(Sender: TObject);
 end;
function IncludeFileName(Line: AnsiString): AnsiString;
implementation
procedure TScriptSourceView.AssignMergedSource(const Value: AnsiString);
var Expression: TRegExpr;
begin
 Source := Value;
 if Files <> nil then begin
   Files.Clear;
   Expression := TRegExpr.Create;
   Expression.Expression := #13#10'//#include<(.*?)>'#13#10;
   if Expression.Exec(Source) then repeat
     Files.Add(Expression.Match[1]);
   until not Expression.ExecNext;
   Expression.Free;
 end;
 ChangedNative(Self);
end;
function IncludeFileName(Line: AnsiString): AnsiString;
var Expression: TRegExpr;
begin
 Expression := TRegExpr.Create;
 Expression.Expression := '//#include<(.*?)>';
 if Expression.Exec(Line) then Result := Expression.Match[1] else Result := '';
 Expression.Free;
end;
procedure TScriptSourceView.ChangedNative(Sender: TObject);
begin raise Exception.Create('Uninstalled native source-change boundary'); end;
end.

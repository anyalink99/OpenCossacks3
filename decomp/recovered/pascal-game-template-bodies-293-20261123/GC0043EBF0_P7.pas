unit GC0043EBF0_P7;
interface
uses Messages, Classes;
type
  TWindowHook = function(var Message: TMessage): Boolean of object;

  { Forms.TApplication, the two methods TaskModalDialog calls }
  TApplication = class(TComponent)
  public
    procedure HookMainWindow(Hook: TWindowHook);
    procedure UnhookMainWindow(Hook: TWindowHook);
  end;

var
  { Forms.Application }
  dep_00900034: TApplication;

implementation

procedure TApplication.HookMainWindow(Hook: TWindowHook);
begin
end;

procedure TApplication.UnhookMainWindow(Hook: TWindowHook);
begin
end;

end.

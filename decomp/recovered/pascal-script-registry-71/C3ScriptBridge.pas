unit C3ScriptBridge;
{ Borrowed native dispatch view: only VMT@0 and registration slot$30 are used.
  It is NOT the owning native script compiler/VM type. Engine instances keep
  original allocation, VMT, managed fields and destruction. }
{$C-}{$R-}
interface
uses C3ScriptHandlers;
type
 TScriptRegistrar=class(TObject)
 public
  procedure Reserved00;virtual;abstract;
  procedure Reserved04;virtual;abstract;
  procedure Reserved08;virtual;abstract;
  procedure Reserved0C;virtual;abstract;
  procedure Reserved10;virtual;abstract;
  procedure Reserved14;virtual;abstract;
  procedure Reserved18;virtual;abstract;
  procedure Reserved1C;virtual;abstract;
  procedure Reserved20;virtual;abstract;
  procedure Reserved24;virtual;abstract;
  procedure Reserved28;virtual;abstract;
  procedure Reserved2C;virtual;abstract;
  procedure RegisterFunction(const Declaration:AnsiString;Handler:PNativeHandlerIdentity);virtual;abstract;
 end;
implementation
end.

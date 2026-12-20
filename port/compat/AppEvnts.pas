unit AppEvnts;
{$I oc3.inc}

{ Compat: Delphi VCL unit AppEvnts. LCL has no TApplicationEvents; its TApplicationProperties (Forms) is the
  component that exposes the TApplication events (OnActivate, OnDeactivate, OnIdle, OnException, ...). }


interface

uses Classes, Forms;

type
  TApplicationEvents = class(TApplicationProperties)
  end;

implementation

end.

unit frmProgress;
{$I oc3.inc}

{ The progress window of the native unit frmProgress (code 0x8E9358..0x8E940C; form resource TPROGRESSFORM,
  VMT 0x8E91BC, instance size $2FC). Ported from the disassembly of decomp/game-g/cossacks.exe; the layout is the
  original form resource (frmProgress.lfm). }

interface

uses Classes, Forms, ComCtrls;

type
  TProgressForm = class(TForm)
    ProgressBarMain: TProgressBar;              { 2F8 }
  public
    procedure Sub_008E9398(Fraction: Single);   { position := Round(Max * Fraction) }
  end;

var
  { 0x906058: the single progress form (created on demand) }
  G00906058: TProgressForm = nil;

procedure Sub_008E9358;                         { free the progress form }
function Sub_008E9374: TProgressForm;           { the progress form, created on first use }

implementation

{$R *.lfm}

{ 0x8E9358 }
procedure Sub_008E9358;
begin
  if G00906058 <> nil then
  begin
    G00906058.Free;
    G00906058 := nil;
  end;
end;

{ 0x8E9374: TProgressForm.Create(nil) }
function Sub_008E9374: TProgressForm;
begin
  if G00906058 = nil then
    G00906058 := TProgressForm.Create(nil);
  Result := G00906058;
end;

{ 0x8E9398: Max is read as Integer and multiplied as x87 extended (fild/fmul), then Round }
procedure TProgressForm.Sub_008E9398(Fraction: Single);
begin
  ProgressBarMain.Position := Round(ProgressBarMain.Max * Fraction);
end;

initialization

finalization
  { 0x8E93CC }
  Sub_008E9358;
end.

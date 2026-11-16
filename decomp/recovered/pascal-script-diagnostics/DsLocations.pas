unit DsLocations;
{ Borrowed native views. No allocation, destruction or VMT installation. }
interface
uses Classes, SysUtils, Types;
{$A1}{$R-}{$Q-}
type
  TCompileOptions = set of 0..31;
  TSymbolFlags = set of 0..31;
  TScriptSymbolView = class
    Native04: array[0..11] of Byte;
    Flags: TSymbolFlags;                 { +10 }
    AddressValue: Integer;               { +14: code VA or stack offset, by symbol kind }
    function AssignAddress(Value: Integer): Boolean;
  end;
  TTokenView = class
    Native04: Integer;
    Text: AnsiString;
    Native0C, Native10: Integer;
    Kind: Byte;
    Column, Line: Integer;
    Native1D: array[0..2] of Byte;
    procedure Clear; virtual;
    procedure AssignToken(Source: TTokenView); virtual;
  end;
  TTokenizerView = class
    Source: AnsiString;
    Position, Native0C: Integer;
    Location: TPoint;
    Previous, Current, Lookahead: TTokenView;
    procedure NativeSlot0; virtual; abstract;
    procedure ScanNative; virtual; abstract;
    procedure SetSource(const Value: AnsiString);
    function Advance: Byte;
  end;
  TProgramView = class
    Native04: array[0..$3F] of Byte;
    Source: AnsiString;                   { +44 }
    CompileInfo: Pointer;                { +48 }
    CodeBuffer: Pointer;                 { +4C }
    OwnedVariables: Pointer;             { +50 }
    MemoryProtection: Cardinal;          { +54 }
    ProtectionApplied: Boolean;         { +58 }
    Native59: array[0..2] of Byte;
    CodeSize: Integer;                   { +5C }
    Native60, RootBlock: Pointer;
    CurrentBlock: Pointer;              { +68 }
    ParentProgram: TProgramView;         { +6C }
    procedure Slot00; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot0C; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Slot1C; virtual; abstract;
    procedure Slot20; virtual; abstract;
    procedure Slot24; virtual; abstract;
    procedure Slot28; virtual; abstract;
    procedure Slot2C; virtual; abstract;
    procedure Slot30; virtual; abstract;
    procedure Slot34; virtual; abstract;
    procedure Slot38; virtual; abstract;
    procedure Slot3C; virtual; abstract;
    procedure Slot40; virtual; abstract;
    procedure Slot44; virtual; abstract;
    function AttachSource(Info: Pointer; const Text: AnsiString): Boolean; virtual;
    procedure DetachCompileInfo; virtual;
    procedure Slot50; virtual; abstract;
    procedure InstallCodeNative(Code: Pointer; Size: Integer); virtual; abstract;
    function RootProgram: TProgramView;
  end;
  TBlockView = class
    Native04: array[0..$5F] of Byte;
    ProgramObject: TProgramView;         { +64 }
  end;
  TWatcherView = class
    Frame: Pointer;
    Block: TBlockView;
    Line, Column: Integer;
    function ProgramObject: TProgramView;
  end;
  TManagerView = class
    Native04: array[0..$3F] of Byte;
    Errors: TStrings;                   { +44 }
    Failed: Boolean;
    procedure ReportError(const MessageFormat: AnsiString; const Args: array of const);
    function CompileOptions(DebugEnabled, RangeChecking: Boolean): TCompileOptions;
    function CompileText(const Text: AnsiString; Options: TCompileOptions): TProgramView;
    function CompileNative(const Text: AnsiString; Options: TCompileOptions;
      const Declaration: AnsiString): TProgramView;
  end;
implementation
function TScriptSymbolView.AssignAddress(Value: Integer): Boolean;
begin
 Result := not (1 in Flags);
 if Result then begin AddressValue := Value; Flags := Flags + [1]; end;
end;
procedure TTokenView.Clear;
begin
 Text := ''; Native0C := 0; Native10 := 0; Kind := 0;
 Column := 0; Line := 0; Native04 := 0;
end;
procedure TTokenView.AssignToken(Source: TTokenView);
begin
 Text := Source.Text; Native0C := Source.Native0C; Native10 := Source.Native10;
 Kind := Source.Kind; Column := Source.Column; Line := Source.Line;
 Native04 := Source.Native04;
end;
procedure TTokenizerView.SetSource(const Value: AnsiString);
begin
 Previous.Clear; Current.Clear; Lookahead.Clear;
 Location := Point(0,0); Position := 1; Native0C := Position;
 Source := Value; Advance;
end;
function TTokenizerView.Advance: Byte;
begin
 Previous.AssignToken(Current); Current.AssignToken(Lookahead);
 Result := Current.Kind; Lookahead.Clear; ScanNative;
end;
function TProgramView.AttachSource(Info: Pointer; const Text: AnsiString): Boolean;
begin
 Result := False;
 if CompileInfo = nil then begin Source := Text; CompileInfo := Info; Result := True; end;
end;
procedure TProgramView.DetachCompileInfo;
begin CompileInfo := nil; end;
function TProgramView.RootProgram: TProgramView;
begin
 if ParentProgram <> nil then Result := ParentProgram.RootProgram else Result := Self;
end;
function TWatcherView.ProgramObject: TProgramView;
begin
 if Block = nil then Result := nil else Result := Block.ProgramObject;
end;
procedure TManagerView.ReportError(const MessageFormat: AnsiString; const Args: array of const);
begin Errors.Add(Format(MessageFormat, Args)); Failed := True; end;
function TManagerView.CompileOptions(DebugEnabled, RangeChecking: Boolean): TCompileOptions;
begin
 if DebugEnabled then Result := [6,8] else Result := [7,8];
 if RangeChecking then Result := Result + [16];
end;
function TManagerView.CompileText(const Text: AnsiString; Options: TCompileOptions): TProgramView;
begin Result := CompileNative(Text, Options, ''); end;
function TManagerView.CompileNative(const Text: AnsiString; Options: TCompileOptions;
 const Declaration: AnsiString): TProgramView;
begin raise Exception.Create('Uninstalled native compile boundary'); end;
end.

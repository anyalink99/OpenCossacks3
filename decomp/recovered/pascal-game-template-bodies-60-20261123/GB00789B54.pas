unit GB00789B54;
interface
procedure sub_00789B54(A: Byte; var B: AnsiString);
implementation
procedure sub_00789B54(A: Byte; var B: AnsiString);
begin
  case A of
1: begin
B := 'pmEdit';
Exit;
end;
2: begin
B := 'pmRun';
Exit;
end;
else begin
B := 'pmNone';
end;
end;
end;
end.

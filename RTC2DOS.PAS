program RTC2DOS;
{
 RTC2DOS is a small Turbo Pascal v3.00B utility to read
 from the V20-MBC the Date and Time from the RTC via opcode $84
 and updates MS-DOS Time and Date.

 Usage: RTC2DOS [/Q] [/?]
   /Q  Quiet mode (suppresses normal output, shows errors only)
   /?  Show help message

 (c) 2026, X-Lent Electronics

 SPDX-License-Identifier: MIT
 See LICENSE for the full license text.
}

type
  Registers = record
    case Integer of
      1: (AX, BX, CX, DX, BP, SI, DI, DS, ES, Flags: Integer);
      2: (AL, AH, BL, BH, CL, CH, DL, DH: Byte);
  end;

const
  EXC_RD_OPCD = $00;  { Execute Read Opcode port }
  STO_OPCD    = $01;  { Store Opcode port }
  SYSFLAGS    = $02;  { System Flags port }
  DATETIME_OP = $84;  { V20-MBC RTC DATETIME opcode (7 bytes) }

var
  Regs: Registers;
  Sec, Min, Hour, DayOfWeek: Byte;
  Day, Month, Yr2000: Byte;
  Year: Integer;
  Quiet: Boolean;
  I: Integer;

function RtcPresent: Boolean;
begin
  { Bit 1 (value 2) of SYSFLAGS, RTC module present }
  RtcPresent := (Port[SYSFLAGS] and $02) <> 0;
end;

procedure WriteTwoDigits(N: Byte);
begin
  if N < 10 then
    Write('0');
  Write(N);
end;

procedure ShowHelp;
begin
  WriteLn('========= *** (c) X-Lent Electronics *** ==========');
  WriteLn(' V20-MBC RTC -> MS-DOS 2.11 Time/Date Sync utility');
  WriteLn;
  WriteLn(' RTC2DOS.COM reads the date and time from the');
  WriteLn(' V20-MBC RTC module and syncs them with the');
  WriteLn(' MS-DOS system clock.');
  WriteLn;
  WriteLn(' Place RTC2DOS.COM in AUTOEXEC.BAT or run,');
  WriteLn(' it from the Command line.');
  WriteLn;
  WriteLn(' Usage: RTC2DOS [/Q] [/?]');
  WriteLn('  /Q  Quiet mode (no output unless an error occurs)');
  WriteLn('  /?  Show this help screen');
  Halt(0);
end;

begin
  Quiet := False;

  { Parse command-line parameters (/Q or /?) }
  for I := 1 to ParamCount do
  begin
    if (ParamStr(I) = '/?') or (ParamStr(I) = '-?') then
      ShowHelp;
    if (ParamStr(I) = '/Q') or (ParamStr(I) = '/q') or
       (ParamStr(I) = '-Q') or (ParamStr(I) = '-q') then
      Quiet := True;
  end;

  if not RtcPresent then
  begin
    WriteLn('Error: No DS3231 RTC module detected!');
    Halt(1);
  end;

  { 1. Select opcode $84 and atomically read all 7 bytes (CLI / STI) }
  Inline($FA);                    { CLI - Disable interrupts during I/O }
  Port[STO_OPCD] := DATETIME_OP;
  Sec       := Port[EXC_RD_OPCD]; { Byte 0: Seconds (0..59) }
  Min       := Port[EXC_RD_OPCD]; { Byte 1: Minutes (0..59) }
  Hour      := Port[EXC_RD_OPCD]; { Byte 2: Hours   (0..23) }
  DayOfWeek := Port[EXC_RD_OPCD]; { Byte 3: Day of week (1..7) }
  Day       := Port[EXC_RD_OPCD]; { Byte 4: Day     (1..31) }
  Month     := Port[EXC_RD_OPCD]; { Byte 5: Month   (1..12) }
  Yr2000    := Port[EXC_RD_OPCD]; { Byte 6: Year since 2000 }
  Inline($FB);                    { STI - Re-enable interrupts }

  Year := 2000 + Yr2000;

  { Check valid date }
  if (Month < 1) or (Month > 12) or (Day < 1) or (Day > 31) then
  begin
    WriteLn('Error: Invalid RTC date received (', Month, '-', Day, '-', Year, ').');
    Halt(1);
  end;

  { 2. Set MS-DOS Date via INT 21h, Function 2Bh }
  FillChar(Regs, SizeOf(Regs), 0);
  Regs.AH := $2B;
  Regs.CX := Year;
  Regs.DH := Month;
  Regs.DL := Day;
  MsDos(Regs);
  if Regs.AL <> 0 then
    WriteLn('Warning: MS-DOS did not accept new Date!');

  { 3. Set MS-DOS Time via INT 21h, Function 2Dh }
  FillChar(Regs, SizeOf(Regs), 0);
  Regs.AH := $2D;
  Regs.CH := Hour;
  Regs.CL := Min;
  Regs.DH := Sec;
  Regs.DL := 0; { Hundredths of seconds }
  MsDos(Regs);
  if Regs.AL <> 0 then
    WriteLn('Warning: MS-DOS did not accept new Time!');

  { Show result unless /Q was passed }
  if not Quiet then
  begin
	WriteLn;
	WriteLn('======== *** (c) X-Lent Electronics *** =========');
    WriteLn('V20-MBC RTC -> MS-DOS 2.11 Time/Date Sync utility');
    Writeln('System Date (MM-DD-YYYY) and Time set to:');
    Write('Date: ');
	WriteTwoDigits(Month); Write('-');
    WriteTwoDigits(Day);   Write('-');
    WriteLn(Year);
    Write('Time: ');
	WriteTwoDigits(Hour);  Write(':');
    WriteTwoDigits(Min);   Write(':');
    WriteTwoDigits(Sec);   WriteLn;
  end;
end.

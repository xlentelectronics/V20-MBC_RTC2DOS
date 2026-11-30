﻿# V20-MBC RTC2DOS Utility for MS-DOS v2.11
RTC2DOS utility is a Turbo Pascal v3.00B application which reads the Date and Time from the V20-MBC Real Time Clock module using the IO Opcode $90 and syncs them with MS-DOS v2.11 Date and Time.  

# MS-DOS v2.11 Time and Date

When you load OS Disk set 2, MS-DOS v2.11 you will notice that the Date and Time are not updated automatically. In IOS S260320-R241023 an IO Opcode $90 is presents to read in MS-DOS the Date and Time from the RTC module. However the handling of the RTC at boot is never implemented in the IO.SYS of MS DOS v2.11. By boot default the Date is set to 01-01-1980 and the Time to 00:00:00. The Date format in MS-DOS v2.11 is MM-DD-YYY.
 You can manually enter the right date and time of course, but that is not what you want. Therefore RTC2DOS utility has been developed to do this automatically for you.

# RTC2DOS Utility

The RTC2DOS utility is a very small .com application which read the Date and Time from the V20-MBC RTC module. When you run the utility it syncs the RTC date and time to the Date and Time registers of MS-DOS v2.11.

## How to use

You can run the utility from the prompt or place it in Autoexec.bat. The last one is mostly recommended, so the Date and Time are automatically set at boot.

<p align="center">
<img src="https://github.com/xlentelectronics/V20-MBC_RTC2DOS/blob/main/Images/MSDOS_Screen.jpg" width="385" />
</p>

Example Autoexec.bat;  
ECHO OFF  
RTC2DOS.COM  
PATH A:\DOS  
prompt $p$g  

For Quiet mode, RTC2DOS.COM /Q. 

## Switches

When yo run RTC2DOS utility with out any options, then it will show a message on the screen and the actual Date and Time.

RTC2DOS can be started with /Q, Quit mode, or with /?, Help screen. With /Q there will be no output to the screen except when an error occurs. /? shows the Help screen.

<p align="center">
<img src="https://github.com/xlentelectronics/V20-MBC_RTC2DOS/blob/main/RTC2DOS/Images/RTC2DOS_HELP.jpg" width="385" />
</p>






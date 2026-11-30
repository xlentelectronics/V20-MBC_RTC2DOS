# V20-MBC RTC2DOS Utility for MS-DOS v2.11

The RTC2DOS utility is a Turbo Pascal v3.00B application that reads the date and time from the V20-MBC Real-Time Clock (RTC) module using IO Opcode `$90` and syncs them with MS-DOS v2.11.

# MS-DOS v2.11 Time and Date

When you load OS Disk set 2 (MS-DOS v2.11), you will notice that the date and time are not updated automatically. In IOS S260320-R241023, an IO Opcode `$90` is present to read the date and time from the RTC module in MS-DOS. However, handling of the RTC at boot was never implemented in the `IO.SYS` of MS-DOS v2.11. By default, the date is set to `01-01-1980` (`MM-DD-YYYY` format), and the time to `00:00:00`.  
You can manually enter the correct date and time, of course, but that is tedious. Therefore, the RTC2DOS utility was developed to do this automatically for you.

# RTC2DOS Utility

The RTC2DOS utility is a very small `.COM` application that reads the date and time from the V20-MBC RTC module. When you run the utility, it syncs the RTC date and time to the date and time registers of MS-DOS v2.11.

## How to use

You can run the utility from the command prompt or place it in `AUTOEXEC.BAT`. The latter is recommended so that the date and time are automatically set at boot.

<p align="center">
<img src="Images/MSDOS_Screen.jpg" width="500" />
</p>

Example `AUTOEXEC.BAT`:
```bat
ECHO OFF
RTC2DOS.COM
PATH A:\DOS
prompt pg
```

For Quiet mode, use `RTC2DOS.COM /Q`.

## Switches

When you run the RTC2DOS utility without any options, it will show a message on the screen along with the current date and time.

RTC2DOS can be started with `/Q` (Quiet mode) or `/?` (Help screen):
* `/Q`: Suppresses all output to the screen, except when an error occurs.
* `/?`: Shows the Help screen.

<p align="center">
<img src="Images/RTC2DOS_HELP.jpg" width="500" />
</p>

## License

This project is licensed under the [MIT License](LICENSE) - see the `LICENSE` file for details.



//Summary
//  Core utility functions
//
//Compiler
//  Delphi
//
//Namespace
//  ST.Core
//
//Description
//  Common utility functions used throughout the application
//
//Copyright
//  (c) POC Implementation
unit ST.Core.Utils;

interface

uses
  System.SysUtils, System.Classes;

type
  TSTCoreUtils = class
  public
    class function GetApplicationVersion: string;
    class function GetComputerName: string;
    class function GetUserName: string;
    class function FormatFileSize(const Size: Int64): string;
    class function IsValidEmail(const Email: string): Boolean;
  end;

implementation

uses
  Winapi.Windows;

{ TSTCoreUtils }

class function TSTCoreUtils.GetApplicationVersion: string;
begin
  Result := '6.32.0.0'; // POC version
end;

class function TSTCoreUtils.GetComputerName: string;
var
  Buffer: array[0..MAX_COMPUTERNAME_LENGTH] of Char;
  Size: DWORD;
begin
  Size := MAX_COMPUTERNAME_LENGTH + 1;
  if Winapi.Windows.GetComputerName(Buffer, Size) then
    Result := string(Buffer)
  else
    Result := 'Unknown';
end;

class function TSTCoreUtils.GetUserName: string;
var
  Buffer: array[0..256] of Char;
  Size: DWORD;
begin
  Size := 257;
  if Winapi.Windows.GetUserName(Buffer, Size) then
    Result := string(Buffer)
  else
    Result := 'Unknown';
end;

class function TSTCoreUtils.FormatFileSize(const Size: Int64): string;
const
  KB = 1024;
  MB = KB * 1024;
  GB = MB * 1024;
begin
  if Size < KB then
    Result := Format('%d bytes', [Size])
  else if Size < MB then
    Result := Format('%.2f KB', [Size / KB])
  else if Size < GB then
    Result := Format('%.2f MB', [Size / MB])
  else
    Result := Format('%.2f GB', [Size / GB]);
end;

class function TSTCoreUtils.IsValidEmail(const Email: string): Boolean;
begin
  // Simple validation
  Result := (Pos('@', Email) > 1) and (Pos('.', Email) > Pos('@', Email));
end;

end.

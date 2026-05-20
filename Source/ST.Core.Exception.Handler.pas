//Summary
//  Global exception handler
//
//Compiler
//  Delphi
//
//Namespace
//  ST.Core
//
//Description
//  Handles unhandled exceptions and logs them
//
//Copyright
//  (c) POC Implementation
unit ST.Core.Exception.Handler;

interface

uses
  System.SysUtils, Vcl.Forms, Vcl.Dialogs;

type
  TSTExceptionHandler = class
  private
    class var FInstance: TSTExceptionHandler;
    procedure ApplicationExceptionHandler(Sender: TObject; E: Exception);
  public
    class procedure Initialize;
    class procedure Finalize;
    class function Instance: TSTExceptionHandler;
  end;

implementation

{ TSTExceptionHandler }

class procedure TSTExceptionHandler.Initialize;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TSTExceptionHandler.Create;
    Application.OnException := FInstance.ApplicationExceptionHandler;
  end;
end;

class procedure TSTExceptionHandler.Finalize;
begin
  if Assigned(FInstance) then
  begin
    Application.OnException := nil;
    FreeAndNil(FInstance);
  end;
end;

class function TSTExceptionHandler.Instance: TSTExceptionHandler;
begin
  Result := FInstance;
end;

procedure TSTExceptionHandler.ApplicationExceptionHandler(Sender: TObject; E: Exception);
var
  ErrorMsg: string;
begin
  // In real V6, this would use JclDebug to get stack trace
  ErrorMsg := Format('An error occurred:'#13#10#13#10 +
                     'Exception: %s'#13#10 +
                     'Message: %s'#13#10#13#10 +
                     'Stack trace would appear here in full version.',
                     [E.ClassName, E.Message]);
  
  MessageDlg(ErrorMsg, mtError, [mbOK], 0);
end;

initialization

finalization
  TSTExceptionHandler.Finalize;

end.

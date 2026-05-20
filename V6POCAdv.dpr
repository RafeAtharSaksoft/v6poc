//Summary
//  V6 POC Advanced Edition Application
//
//Compiler
//  Delphi
//
//Namespace
//  ST & V6
//
//Description
//  Proof of Concept implementation mimicking V6 Advanced architecture
//  Window and Door Management System - Advanced Edition
//
//Initial author
//  POC Implementation, 2026
//
//Copyright
//  (c) POC Implementation
program V6POCAdv;

{$APPTYPE GUI}

{$R *.res}

uses
  Vcl.Forms,
  // Core framework units
  ST.Core.Collection.IntegerList in 'Source\ST.Core.Collection.IntegerList.pas',
  ST.Core.Collection.FastStringList in 'Source\ST.Core.Collection.FastStringList.pas',
  ST.Core.Exception.Handler in 'Source\ST.Core.Exception.Handler.pas',
  ST.Core.Utils in 'Source\ST.Core.Utils.pas',
  // Business logic units
  V6.Core.Customer in 'Source\V6.Core.Customer.pas',
  V6.BL.Frame.Dimensions in 'Source\V6.BL.Frame.Dimensions.pas',
  V6.BL.Pricing in 'Source\V6.BL.Pricing.pas',
  V6.Core.Quote in 'Source\V6.Core.Quote.pas',
  V6.Core.Product in 'Source\V6.Core.Product.pas',
  V6.Core.Order in 'Source\V6.Core.Order.pas',
  V6.Core.ActivityLog in 'Source\V6.Core.ActivityLog.pas',
  // Forms
  V6.Main.Form in 'Source\V6.Main.Form.pas' {MainForm},
  V6.Customer.Detail.Form in 'Source\V6.Customer.Detail.Form.pas' {CustomerDetailForm},
  V6.Product.Detail.Form in 'Source\V6.Product.Detail.Form.pas' {ProductDetailForm},
  V6.Quote.Detail.Form in 'Source\V6.Quote.Detail.Form.pas' {QuoteDetailForm},
  V6.UI.QuoteEditor in 'Source\V6.UI.QuoteEditor.pas';

begin
  // Initialize exception handler
  TSTExceptionHandler.Initialize;
  
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'V6 POC Advanced - Window and Door Management';
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.

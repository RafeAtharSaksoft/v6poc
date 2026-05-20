//Summary
//  Quote editor entry point (POC namesake of V6.UI.QuoteEditor)
//
//Description
//  Facade over the modal quote detail form so callers match full-V6 naming.
//
//Copyright
//  (c) POC Implementation
unit V6.UI.QuoteEditor;

interface

uses
  V6.Core.Quote,
  V6.Core.Product;

type
  Tv6QuoteEditor = class
  public
    class function OpenQuote(AQuote: TQuote; const ACustomerCaption: string;
      AProductCatalog: TProductCatalog): Boolean;
    class function CreateNewQuote(AQuote: TQuote; ACustomerMgr: TObject;
      AProductCatalog: TProductCatalog): Boolean;
  end;

implementation

uses
  V6.Quote.Detail.Form;

class function Tv6QuoteEditor.OpenQuote(AQuote: TQuote; const ACustomerCaption: string;
  AProductCatalog: TProductCatalog): Boolean;
begin
  Result := TQuoteDetailForm.Execute(AQuote, ACustomerCaption, AProductCatalog);
end;

class function Tv6QuoteEditor.CreateNewQuote(AQuote: TQuote; ACustomerMgr: TObject;
  AProductCatalog: TProductCatalog): Boolean;
begin
  Result := TQuoteDetailForm.ExecuteNew(AQuote, ACustomerMgr, AProductCatalog);
end;

end.

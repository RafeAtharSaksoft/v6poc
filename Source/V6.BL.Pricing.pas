//Summary
//  Money / tax helpers for quotes (POC)
//
//Namespace
//  V6.BL
//
//Description
//  Small pricing utilities analogous to tax and rounding logic in full V6.
//  Keeps currency rounding in one place for the POC domain layer.
//
//Copyright
//  (c) POC Implementation
unit V6.BL.Pricing;

interface

uses
  System.SysUtils;

type
  /// <summary>Net, tax, and gross components for a single tax calculation step.</summary>
  Tv6MoneyTaxSplit = record
    TaxableNet: Currency;
    Tax: Currency;
    Gross: Currency;
  end;

/// <summary>Rounds to two decimal places (banker-style not required for POC).</summary>
function v6RoundCurrency(const AValue: Currency): Currency;

/// <summary>Tax from a taxable net; returns zero when exempt or rate is non-positive.</summary>
function v6TaxFromTaxableNet(const ATaxableNet: Currency; const ATaxRatePct: Double;
  ATaxExempt: Boolean): Currency;

/// <summary>Fills Tax and Gross from taxable net (Gross = TaxableNet + Tax).</summary>
function v6SplitTax(const ATaxableNet: Currency; const ATaxRatePct: Double;
  ATaxExempt: Boolean): Tv6MoneyTaxSplit;

implementation

function v6RoundCurrency(const AValue: Currency): Currency;
begin
  Result := Round(AValue * 100) / 100;
end;

function v6TaxFromTaxableNet(const ATaxableNet: Currency; const ATaxRatePct: Double;
  ATaxExempt: Boolean): Currency;
var
  Base: Currency;
begin
  if ATaxExempt or (ATaxRatePct <= 0) then
    Exit(0);
  Base := ATaxableNet;
  if Base < 0 then
    Base := 0;
  Result := v6RoundCurrency(Base * ATaxRatePct / 100);
end;

function v6SplitTax(const ATaxableNet: Currency; const ATaxRatePct: Double;
  ATaxExempt: Boolean): Tv6MoneyTaxSplit;
begin
  Result.TaxableNet := ATaxableNet;
  Result.Tax := v6TaxFromTaxableNet(ATaxableNet, ATaxRatePct, ATaxExempt);
  Result.Gross := v6RoundCurrency(ATaxableNet + Result.Tax);
end;

end.

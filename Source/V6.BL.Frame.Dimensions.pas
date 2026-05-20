//Summary
//  Frame opening dimensions (POC)
//
//Compiler
//  Delphi
//
//Namespace
//  V6.BL.Frame
//
//Description
//  Minimal geometry helpers analogous to full V6 frame dimension logic
//  (see V6.BL.Frame.Dimension.* in the main product). No CAD or rendering.
//
//Copyright
//  (c) POC Implementation
unit V6.BL.Frame.Dimensions;

interface

uses
  System.SysUtils;

type
  /// <summary>Length unit hint for display (full V6 uses richer unit systems).</summary>
  eTLengthUnit = (luMillimetre, luMetre);

  /// <summary>Opening size in millimetres (typical window/door schedule fields).</summary>
  TOpeningSizeMm = record
    WidthMm: Double;
    HeightMm: Double;
    class function Create(const AWidthMm, AHeightMm: Double): TOpeningSizeMm; static;
    function AreaSquareMm: Double;
    function PerimeterMm: Double;
    function ToDisplayString: string;
  end;

function v6FormatOpeningMm(const AWidthMm, AHeightMm: Double): string;
function v6OpeningAreaSquareMm(const AWidthMm, AHeightMm: Double): Double;
function v6OpeningPerimeterMm(const AWidthMm, AHeightMm: Double): Double;

implementation

{ TOpeningSizeMm }

class function TOpeningSizeMm.Create(const AWidthMm, AHeightMm: Double): TOpeningSizeMm;
begin
  Result.WidthMm := AWidthMm;
  Result.HeightMm := AHeightMm;
end;

function TOpeningSizeMm.AreaSquareMm: Double;
begin
  Result := v6OpeningAreaSquareMm(WidthMm, HeightMm);
end;

function TOpeningSizeMm.PerimeterMm: Double;
begin
  Result := v6OpeningPerimeterMm(WidthMm, HeightMm);
end;

function TOpeningSizeMm.ToDisplayString: string;
begin
  Result := v6FormatOpeningMm(WidthMm, HeightMm);
end;

function v6OpeningAreaSquareMm(const AWidthMm, AHeightMm: Double): Double;
begin
  Result := AWidthMm * AHeightMm;
end;

function v6OpeningPerimeterMm(const AWidthMm, AHeightMm: Double): Double;
begin
  Result := 2 * (AWidthMm + AHeightMm);
end;

function v6FormatOpeningMm(const AWidthMm, AHeightMm: Double): string;
begin
  Result := Format('%.0f x %.0f mm', [AWidthMm, AHeightMm]);
end;

end.

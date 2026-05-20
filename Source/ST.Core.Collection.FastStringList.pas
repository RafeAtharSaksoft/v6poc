//Summary
//  Fast string list implementation
//
//Compiler
//  Delphi
//
//Namespace
//  ST.Core
//
//Description
//  Wrapper around TStringList with additional functionality
//
//Copyright
//  (c) POC Implementation
unit ST.Core.Collection.FastStringList;

interface

uses
  System.SysUtils, System.Classes;

type
  TSTFastStringList = class
  private
    FList: TStringList;
    function GetCount: Integer;
    function GetText: string;
    procedure SetText(const Value: string);
    function GetItem(Index: Integer): string;
    procedure SetItem(Index: Integer; const Value: string);
  public
    constructor Create;
    destructor Destroy; override;
    
    procedure Add(const S: string);
    procedure Clear;
    procedure Delete(Index: Integer);
    function IndexOf(const S: string): Integer;
    procedure LoadFromFile(const FileName: string);
    procedure SaveToFile(const FileName: string);
    
    property Count: Integer read GetCount;
    property Items[Index: Integer]: string read GetItem write SetItem; default;
    property Text: string read GetText write SetText;
  end;

implementation

{ TSTFastStringList }

constructor TSTFastStringList.Create;
begin
  inherited Create;
  FList := TStringList.Create;
end;

destructor TSTFastStringList.Destroy;
begin
  FList.Free;
  inherited;
end;

procedure TSTFastStringList.Add(const S: string);
begin
  FList.Add(S);
end;

procedure TSTFastStringList.Clear;
begin
  FList.Clear;
end;

procedure TSTFastStringList.Delete(Index: Integer);
begin
  FList.Delete(Index);
end;

function TSTFastStringList.GetCount: Integer;
begin
  Result := FList.Count;
end;

function TSTFastStringList.GetItem(Index: Integer): string;
begin
  Result := FList[Index];
end;

function TSTFastStringList.GetText: string;
begin
  Result := FList.Text;
end;

function TSTFastStringList.IndexOf(const S: string): Integer;
begin
  Result := FList.IndexOf(S);
end;

procedure TSTFastStringList.LoadFromFile(const FileName: string);
begin
  FList.LoadFromFile(FileName);
end;

procedure TSTFastStringList.SaveToFile(const FileName: string);
begin
  FList.SaveToFile(FileName);
end;

procedure TSTFastStringList.SetItem(Index: Integer; const Value: string);
begin
  FList[Index] := Value;
end;

procedure TSTFastStringList.SetText(const Value: string);
begin
  FList.Text := Value;
end;

end.

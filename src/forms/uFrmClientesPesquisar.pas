unit uFrmClientesPesquisar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, uDmConexao, uClienteService, uCliente,
  System.RegularExpressions, System.StrUtils;

type
  TfrmClientesPesquisar = class(TForm)
    dbgClientes: TDBGrid;
    pnMenu: TPanel;
    lblCodigo: TLabel;
    lblNome: TLabel;
    edtCodigo: TEdit;
    edtNome: TEdit;
    pnRodape: TPanel;
    pnRegistros: TPanel;
    lblRegistros: TLabel;
    lblQtdeRegistros: TLabel;
    tbPesquisar: TToolBar;
    btnVoltar: TToolButton;
    btnPesquisar: TToolButton;
    btnConfirmar: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVoltarClick(Sender: TObject);
    procedure btnPesquisarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbgClientesDblClick(Sender: TObject);
    procedure dbgClientesDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
    Cliente: TCliente;
    Service: TClienteService;
    dsClientes: TDataSource;
    fdqClientes: TFDQuery;
    function FormatarTelefone(sTelefone: string): string;
  public
    { Public declarations }
  end;

var
  frmClientesPesquisar: TfrmClientesPesquisar;

implementation

uses
  uFrmClientes;
{$R *.dfm}

{ TfrmClientesPesquisar }

procedure TfrmClientesPesquisar.btnConfirmarClick(Sender: TObject);
begin
  if (frmClientesRegistrar <> nil) and not (fdqClientes.IsEmpty) then
  begin
    Cliente.Id                   := dbgClientes.DataSource.DataSet.FieldByName('id').AsInteger;
    Cliente.Nome                 := dbgClientes.DataSource.DataSet.FieldByName('nome').AsString;
    Cliente.Email                := dbgClientes.DataSource.DataSet.FieldByName('email').AsString;
    Cliente.Telefone             := dbgClientes.DataSource.DataSet.FieldByName('telefone').AsString;
    Cliente.Endereco.Id          := dbgClientes.DataSource.DataSet.FieldByName('endereco_id').AsInteger;
    Cliente.Endereco.Complemento := dbgClientes.DataSource.DataSet.FieldByName('complemento').AsString;
    Cliente.Endereco.Cep         := dbgClientes.DataSource.DataSet.FieldByName('cep').AsString;
    Cliente.Endereco.Latitude    := dbgClientes.DataSource.DataSet.FieldByName('latitude').AsFloat;
    Cliente.Endereco.Longitude   := dbgClientes.DataSource.DataSet.FieldByName('longitude').AsFloat;
    Cliente.Endereco.Logradouro  := dbgClientes.DataSource.DataSet.FieldByName('logradouro').AsString;
    Cliente.Endereco.Bairro      := dbgClientes.DataSource.DataSet.FieldByName('bairro').AsString;
    Cliente.Endereco.Cidade      := dbgClientes.DataSource.DataSet.FieldByName('cidade').AsString;
    Cliente.Endereco.Estado      := dbgClientes.DataSource.DataSet.FieldByName('estado').AsString;
    Cliente.Endereco.Numero      := dbgClientes.DataSource.DataSet.FieldByName('numero').AsString;
    Cliente.Endereco.CodigoIBGE  := dbgClientes.DataSource.DataSet.FieldByName('codigo_ibge').AsInteger;
    Cliente.Endereco.Referencia  := dbgClientes.DataSource.DataSet.FieldByName('referencia').AsString;

    frmClientesRegistrar.recebeCliente(Cliente);
    Close;
  end;
end;

procedure TfrmClientesPesquisar.btnPesquisarClick(Sender: TObject);
begin
  Cliente.Nome   := edtNome.Text;
  Cliente.Codigo := edtCodigo.Text;

  dsClientes.DataSet     := nil;
  FreeAndNil(fdqClientes);

  fdqClientes    := Service.Listar(Cliente);

  if fdqClientes.IsEmpty then
    Application.MessageBox('Não há registros na consulta!', 'Atenção!', MB_OK + MB_ICONWARNING);

  dsClientes.DataSet       := fdqClientes;
  dbgClientes.DataSource   := dsClientes;
  lblQtdeRegistros.Caption := fdqClientes.RecordCount.ToString;
end;

procedure TfrmClientesPesquisar.btnVoltarClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmClientesPesquisar.dbgClientesDblClick(Sender: TObject);
begin
  btnConfirmar.Click;
end;

procedure TfrmClientesPesquisar.dbgClientesDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  sTexto: string;
begin
  if gdSelected in State then
  begin
    dbgClientes.Canvas.Brush.Color := clNavy;
    dbgClientes.Canvas.Font.Color  := clWhite;
  end
  else if dbgClientes.DataSource.DataSet.RecNo mod 2 = 0 then
    dbgClientes.Canvas.Brush.Color := $00673AB7;
  if Column.FieldName = 'telefone' then
  begin
    dbgClientes.Canvas.FillRect(Rect);
    dbgClientes.Canvas.TextRect(Rect, Rect.Left + 2, Rect.Top + 2, FormatarTelefone(Column.Field.AsString));
    Exit;
  end;
  dbgClientes.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

function TfrmClientesPesquisar.FormatarTelefone(sTelefone: string): string;
var
  sPattern: string;
begin
  sTelefone := TRegEx.Replace(sTelefone, '\D', '');
  sPattern  := IfThen(sTelefone.Length = 11, '(\d{2})(\d{5})(\d{4})', '(\d{2})(\d{4})(\d{4})');

  Result := TRegEx.Replace(sTelefone, sPattern, '($1) $2-$3');
end;

procedure TfrmClientesPesquisar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  try
    dsClientes.DataSet := nil;
    FreeAndNil(fdqClientes);

    dsClientes.Free;
    Cliente.Free;
    Service.Free;
  finally
    Action               := caFree;
    frmClientesPesquisar := nil;
  end;
end;

procedure TfrmClientesPesquisar.FormCreate(Sender: TObject);
begin
  Cliente     := TCliente.Create;
  Service     := TClienteService.Create(dmConexao.FDConnection);
  dsClientes  := TDataSource.Create(nil);

  dbgClientes.Color           := clBlack;
  dbgClientes.FixedColor      := $00202020;
  dbgClientes.Font.Color      := clWhite;
  dbgClientes.TitleFont.Color := clWhite;
  dbgClientes.TitleFont.Style := [fsBold];
  dbgClientes.DrawingStyle    := gdsClassic;
  dbgClientes.ParentColor     := False;
end;

procedure TfrmClientesPesquisar.FormShow(Sender: TObject);
begin
  dsClientes.DataSet     := nil;
  FreeAndNil(fdqClientes);

  fdqClientes            := Service.Listar(Cliente);

  if fdqClientes.IsEmpty then
    Application.MessageBox('Não há registros na consulta!', 'Atenção!', MB_OK + MB_ICONWARNING);

  dsClientes.DataSet       := fdqClientes;
  dbgClientes.DataSource   := dsClientes;
  lblQtdeRegistros.Caption := fdqClientes.RecordCount.ToString;
end;

end.

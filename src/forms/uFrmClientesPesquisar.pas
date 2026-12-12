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
  if (frmProfissionaisRegistrar <> nil) and not (fdqProfissionais.IsEmpty) then
  begin
    Profissional.Id                := dbgProfissionais.DataSource.DataSet.FieldByName('id').AsInteger;
    Profissional.Nome              := dbgProfissionais.DataSource.DataSet.FieldByName('nome').AsString;
    Profissional.Bio               := dbgProfissionais.DataSource.DataSet.FieldByName('bio').AsString;
    Profissional.Email             := dbgProfissionais.DataSource.DataSet.FieldByName('email').AsString;
    Profissional.Telefone          := dbgProfissionais.DataSource.DataSet.FieldByName('telefone').AsString;
    Profissional.Latitude          := dbgProfissionais.DataSource.DataSet.FieldByName('latitude').AsFloat;
    Profissional.Longitude         := dbgProfissionais.DataSource.DataSet.FieldByName('longitude').AsFloat;
    Profissional.RaioAtendimentoKm := dbgProfissionais.DataSource.DataSet.FieldByName('raio').AsFloat;

    frmProfissionaisRegistrar.recebeProfissional(Profissional);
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

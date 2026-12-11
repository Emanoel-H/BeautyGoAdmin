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

{$R *.dfm}

end.

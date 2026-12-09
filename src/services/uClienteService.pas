unit uClienteService;

interface

uses
  System.SysUtils, IRepositorio, uCliente, FireDAC.Comp.Client, uClienteDAO,
  Vcl.Forms, Winapi.Windows;

type
  TClienteService = class

    private
      FDAO: Repositorio<TCliente>;
      ClienteDAO: TClienteDAO;
    public
      constructor Create(AConexao: TFDConnection);
      destructor Destroy; override;

      function Salvar(AProfissional: TCliente): Int64;
      procedure Excluir(AProfissional: TCliente);
      function Listar(AProfissional: TCliente): TFDQuery;
  end;
implementation

{ TClienteService }

constructor TClienteService.Create(AConexao: TFDConnection);
begin
  FDAO := TClienteDAO.Create(AConexao);
end;

destructor TClienteService.Destroy;
begin

  inherited;
end;

procedure TClienteService.Excluir(AProfissional: TCliente);
begin

end;

function TClienteService.Listar(AProfissional: TCliente): TFDQuery;
begin

end;

function TClienteService.Salvar(AProfissional: TCliente): Int64;
begin

end;

end.

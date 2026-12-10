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

      function Salvar(ACliente: TCliente): Int64;
      procedure Excluir(ACliente: TCliente);
      function Listar(ACliente: TCliente): TFDQuery;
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

procedure TClienteService.Excluir(ACliente: TCliente);
begin
  if FDAO.Existe(ACliente) then
    raise Exception.Create('Este cliente possui pedidos vinculados e não pode ser excluído.');

  FDAO.Deletar(ACliente);
end;

function TClienteService.Listar(ACliente: TCliente): TFDQuery;
begin
  Result := FDAO.Listar(ACliente);
end;

function TClienteService.Salvar(ACliente: TCliente): Int64;
begin

end;

end.

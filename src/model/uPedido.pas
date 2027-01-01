unit uPedido;

interface
uses
  System.SysUtils, uCategoria, uServicoOferecido, uProfissional, uCliente;
type
  TPedido = class
    private
      private
      iId: Int64;
      Categoria: TCategoria;
      Profissional: TProfissional;
      Cliente: TCliente;
      ServicoOferecido: TServicoOferecido;
      sStatus: string;
      sCodigo: string;
      cPrecoCobrado: Currency;
      dataAgendamento: TDateTime;
    public
      constructor Create();
      destructor Destroy; override;

      property Id: Int64 read iId write iId;
      property Categoria: TCategoria read Categoria write Categoria;
      property Profissional: TProfissional read Profissional write Profissional;
      property ServicoOferecido: TServicoOferecido read ServicoOferecido write ServicoOferecido;
      property Cliente: TCliente read Cliente write Cliente;
      property Codigo: string read sCodigo write sCodigo;
      property Status: string read sStatus write sStatus;
      property PrecoCobrado: Currency read cPrecoCobrado write cPrecoCobrado;
      property DataAgendamento: TDateTime read dataAgendamento write dataAgendamento;
    public

  end;
implementation

{ TPedido }

constructor TPedido.Create;
begin
  Categoria        := TCategoria.Create;
  Profissional     := TProfissional.Create;
  ServicoOferecido := TServicoOferecido.Create;
  Cliente          := TCliente.Create;
end;

destructor TPedido.Destroy;
begin
  Categoria.Free;
  Profissional.Free;
  ServicoOferecido.Free;
  Cliente.Free;
  inherited;
end;

end.

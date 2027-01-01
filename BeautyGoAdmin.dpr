program BeautyGoAdmin;

uses
  Vcl.Forms,
  uFrmMain in 'src\forms\uFrmMain.pas' {frmMain},
  uDmConexao in 'src\connection\uDmConexao.pas' {dmConexao: TDataModule},
  Vcl.Themes,
  Vcl.Styles,
  uCategoria in 'src\model\uCategoria.pas',
  IRepositorio in 'src\interfaces\IRepositorio.pas',
  uCategoriaDAO in 'src\dao\uCategoriaDAO.pas',
  uCategoriaService in 'src\services\uCategoriaService.pas',
  uFrmCategorias in 'src\forms\uFrmCategorias.pas' {frmCategoriasRegistrar},
  uFrmCategoriasPesquisar in 'src\forms\uFrmCategoriasPesquisar.pas' {frmCategoriasPesquisar},
  uProfissional in 'src\model\uProfissional.pas',
  uServicoOferecido in 'src\model\uServicoOferecido.pas',
  uProfissionalDAO in 'src\dao\uProfissionalDAO.pas',
  uProfissionalService in 'src\services\uProfissionalService.pas',
  uFrmProfissionais in 'src\forms\uFrmProfissionais.pas' {frmProfissionaisRegistrar},
  uFrmProfissionaisPesquisar in 'src\forms\uFrmProfissionaisPesquisar.pas' {frmProfissionaisPesquisar},
  uFrmServicosPesquisar in 'src\forms\uFrmServicosPesquisar.pas' {frmServicosPesquisar},
  uGeocodingService in 'src\services\uGeocodingService.pas',
  uCliente in 'src\model\uCliente.pas',
  uClienteDAO in 'src\dao\uClienteDAO.pas',
  uClienteService in 'src\services\uClienteService.pas',
  uFrmClientes in 'src\forms\uFrmClientes.pas' {frmClientesRegistrar},
  uFrmClientesPesquisar in 'src\forms\uFrmClientesPesquisar.pas' {frmClientesPesquisar},
  uEndereco in 'src\model\uEndereco.pas',
  uEnderecoDAO in 'src\dao\uEnderecoDAO.pas',
  uEnderecoService in 'src\services\uEnderecoService.pas',
  uPedido in 'src\model\uPedido.pas',
  uPedidoDAO in 'src\dao\uPedidoDAO.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Windows11 Dark');
  Application.CreateForm(TdmConexao, dmConexao);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.

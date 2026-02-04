program Solution;

{$mode objfpc}{$H+}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  {$IFDEF HASAMIGA}
  athreads,
  {$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms, principal, DataModule, zcomponent, cadastropadrao, CadastroVendedor,
  lazcontrols, datetimectrls, rxnew, cadastrotransportador, cadastrotipocliente,
  cadastroatividade, cadastroGrupo, CadastroRegiao, CadastroRepresentada,
  CadastroProduto, help, help_Transportador, help_Representada, Help_Cidade,
  help_Grupo, help_Produtos, help_vendedor, help_cliente, help_tipocliente,
  help_regiao, help_atividade, pedido, ImpressaoPedido, senha,
  RelAnaliseMensalPedidos, relacaopedidos, exporta, cadastrocliente, 
cadastroCli_Representada;

{$R *.res}

begin
  RequireDerivedFormResource:=True;
  Application.Scaled:=True;
  {$PUSH}{$WARN 5044 OFF}
  Application.MainFormOnTaskbar:=True;
  {$POP}
  Application.Initialize;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TdtmSolution, dtmSolution);
  Application.CreateForm(TfrmSenha, frmSenha);
  Application.Run;
end.


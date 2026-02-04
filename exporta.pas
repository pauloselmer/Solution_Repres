unit exporta;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  Buttons, ZDataset, JvValidateEdit, JvXPButtons, ListFilterEdit, rxtoolbar,
  rxfolderlister, rxctrls, rxspin, RxAboutDialog, help_vendedor, Help_Cidade,
  help_regiao, help_atividade, help_tipocliente, help_cliente;

type

  { TfrmExporta }

  TfrmExporta = class(TForm)
    bbBuscarPasta: TBitBtn;
    btGerarExcel: TJvXPButton;
    btSair: TJvXPButton;
    edDDD: TEdit;
    frmHelpAtividade1: TfrmHelpAtividade;
    frmHelpCidade1: TfrmHelpCidade;
    frmHelpRegiao1: TfrmHelpRegiao;
    frmHelpTipoCliente1: TfrmHelpTipoCliente;
    frmHelpVendedor1: TfrmHelpVendedor;
    Label1: TLabel;
    lbePasta: TLabeledEdit;
    Panel1: TPanel;
    procedure bbBuscarPastaClick(Sender: TObject);
    procedure btGerarExcelClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private

  public

  end;

var
  frmExporta: TfrmExporta;

implementation

uses
  DataModule,Principal, ComObj;

{$R *.lfm}

{ TfrmExporta }

procedure TfrmExporta.bbBuscarPastaClick(Sender: TObject);
var
  DirDialog: TSelectDirectoryDialog;

begin
  DirDialog := TSelectDirectoryDialog.Create(nil);
  try
      // Diretório inicial
    DirDialog.InitialDir := GetCurrentDir;
    // Título da janela
    DirDialog.Title := 'Selecione uma pasta';
    // Opções adicionais
    DirDialog.Options := [ofPathMustExist, ofEnableSizing];

    // Executa o diálogo
    if DirDialog.Execute then
    begin
       lbePasta.Text := DirDialog.FileName;
    end else
    begin
       ShowMessage('Nenhuma pasta selecionada.');
    end;
  finally
    DirDialog.Free;
  end;
end;

procedure TfrmExporta.btGerarExcelClick(Sender: TObject);
var
wqry : TZQuery;
wfoi : integer;
linha : Integer;
coluna : integer;
planilha : variant;
valorcampo : string;

begin
  wqry := TZQuery.Create(Nil);
  wqry.Connection := DataModule.dtmSolution.dbSolution;
  wqry.Sql.Clear;
  wqry.SQL.Add('SELECT A.CODCLIENTE,A.RAZAOSOCIAL,A.NOMEFANTASIA,A.COD_CIDADE,A.ENDERECO,');
  wqry.SQL.Add('       A.CIDADE,A.FONE,A.FAX,A.CONTATO,A.EMAIL,A.TIPOCLIENTE,A.CGC,A.INSCRICAOESTADUAL,');
  wqry.SQL.Add('       A.BAIRRO, A.CEP, A.UF,D.REGIAO,A.CODATIVIDADE,E.CODVENDEDOR');
  wqry.SQL.Add('       FROM CLIENTE A');
  wqry.SQL.Add('       INNER JOIN CIDADE D ON A.COD_CIDADE = D.COD_CIDADE');
  wqry.SQL.Add('       INNER JOIN CLI_REPRESENTADA E ON E.CODCLIENTE = A.CODCLIENTE');
  wfoi := 0;
  if frmHelpVendedor1.edCodVendedor.Text <> '' then
  begin
     wqry.Sql.Add('WHERE E.CODVENDEDOR='+chr(39)+frmHelpVendedor1.edCodVendedor.Text+chr(39));
     wfoi := 1;
  end;
  if frmHelpCidade1.edCodCidade.Text <> '' then
  begin
     if wfoi = 0 then
     begin
        wqry.Sql.add('WHERE A.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
        wfoi := 1;
     end else begin
       wqry.Sql.add('AND A.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
     end;
  end;
  if frmHelpRegiao1.edRegiao.Text <> '' then
  begin
     if wfoi = 0 then
     begin
        wqry.Sql.add('WHERE D.REGIAO = '+chr(39)+frmHelpRegiao1.edRegiao.Text+chr(39));
        wfoi := 1;
     end else begin
       wqry.Sql.add('AND D.REGIAO = '+chr(39)+frmHelpRegiao1.edRegiao.Text+chr(39));
     end;
  end;
  if frmHelpAtividade1.edCodAtividade.Text <> '' then
  begin
     if wfoi = 0 then
     begin
        wqry.Sql.add('WHERE A.CODATIVIDADE = '+chr(39)+frmHelpAtividade1.edCodAtividade.Text+chr(39));
        wfoi := 1;
     end else begin
        wqry.Sql.add('AND A.CODATIVIDADE = '+chr(39)+frmHelpAtividade1.edCodAtividade.Text+chr(39));
     end;
  end;
  if frmHelpTipoCliente1.edTipoCliente.Text <> '' then
  begin
     if wfoi = 0 then
     begin
        wqry.Sql.add('WHERE A.TIPOCLIENTE = '+chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
        wfoi := 1;
     end else begin
        wqry.Sql.add('AND A.TIPOCLIENTE = '+chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
     end;
  end;

  if edDDD.Text <> '' then
  begin
     if wfoi = 0 then
     begin
        wqry.Sql.add('WHERE SUBSTRING(A.FONE FROM 1 FOR 2)= '+chr(39)+edDDD.Text+chr(39));
        wfoi := 1;
     end else begin
        wqry.Sql.add('AND SUBSTRING(B.FONE FROM 1 FOR 2)= '+chr(39)+edDDD.Text+chr(39));
     end;
  end;

  wqry.Open;




  planilha:= CreateoleObject('Excel.Application');
  planilha.WorkBooks.add(1);
  planilha.caption := 'Exportando dados do dbGrid, dataset ou query para o Excel';
  planilha.visible := true;

  wqry.First;
  for linha := 0 to wqry.RecordCount - 1 do
  begin
    for coluna := 1 to wqry.FieldCount do
    begin
      valorcampo := wqry.Fields[coluna - 1].AsString;
      planilha.cells[linha + 2,coluna] := valorCampo;
    end;
    wqry.Next;
  end;
  for coluna := 1 to wqry.FieldCount do
  begin
    valorcampo := wqry.Fields[coluna - 1].DisplayLabel;
    planilha.cells[1,coluna] := valorcampo;
  end;
  planilha.columns.Autofit;


end;

procedure TfrmExporta.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmExporta.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  CloseAction := CaFree;
end;

procedure TfrmExporta.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := True;
end;

end.


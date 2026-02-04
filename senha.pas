unit senha;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  LR_Shape, rxctrls, JvXPButtons;

type

  { TfrmSenha }

  TfrmSenha = class(TForm)
    edCodUsuario: TEdit;
    edSenha: TEdit;
    btLogin: TJvXPButton;
    btSair: TJvXPButton;
    Image1: TImage;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    procedure btLoginClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  frmSenha: TfrmSenha;

implementation

uses
  principal, DataModule;

{$R *.lfm}

{ TfrmSenha }

procedure TfrmSenha.FormCreate(Sender: TObject);
begin
  //edCodUsuario.SetFocus;
  DataModule.dtmSolution.qryUsuario.Active:= True;

end;

procedure TfrmSenha.btSairClick(Sender: TObject);
begin
  DataModule.dtmSolution.qryUsuario.Active:= False;
  WAcesso := False;
  Close;
end;

procedure TfrmSenha.btLoginClick(Sender: TObject);
var
wresp : boolean;
begin
   if edCodUsuario.Text = '' then
   begin
      ShowMessage('Obrigatório informar o Cód do Usuário');
      edCodUsuario.SetFocus;
      Abort;
   end;

   wresp := Datamodule.dtmSolution.qryUsuario.Locate('CodUsuario',edCodUsuario.Text,[]);
   if wresp = False then begin
      ShowMessage('Usuário não encontrado');
      edCodUsuario.SetFocus;
      Abort;
   end;


   if edSenha.Text <> Datamodule.dtmSolution.qryUsuario.FieldByName('Senha').Value then
   begin
      showMessage('Senha Incorreta');
      edSenha.SetFocus;
   end else
   begin
      WAcesso := True;
      WCodUsuario := edCodUsuario.Text;
      WNomeUsuario:= Datamodule.dtmSolution.qryUsuario.FieldByName('nome').Value;
      DataModule.dtmSolution.qryUsuario.Active:= False;
      Close;
   end;
end;

end.


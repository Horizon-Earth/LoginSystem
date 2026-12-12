package loginsystem.util;

import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;
import javafx.scene.layout.VBox;

public class Alertas {

    private Alertas() {
    }

    public static void mostrarErro(String titulo, String mensagem) {
        Alert alerta = new Alert(Alert.AlertType.ERROR);
        alerta.setTitle(titulo);
        alerta.setHeaderText(titulo);
        alerta.setContentText(mensagem);
        alerta.showAndWait();
    }

    public static void mostrarErroBanco(String detalhe) {
        mostrarErro("Erro de conexão",
                "Não foi possível conectar ao MySQL. Confira se o serviço está iniciado, "
                + "se o banco e a tabela foram criados com database/scripts/schema.sql e se "
                + "resources/db.properties contém a URL, o usuário e a senha corretos.\n\n"
                + "Consulte a seção 'Como executar' do README para configurar o banco.\n\n"
                + "Detalhe: " + (detalhe == null || detalhe.isBlank()
                        ? "sem detalhes fornecidos pelo driver MySQL." : detalhe));
    }

    public static void mostrarInfo(String titulo, String mensagem) {
        Alert alerta = new Alert(Alert.AlertType.INFORMATION);
        alerta.setTitle(titulo);
        alerta.setHeaderText(titulo);
        alerta.setContentText(mensagem);
        alerta.showAndWait();
    }

    public static void mostrarIndisponivel() {
        TextField campo = new TextField("indisponível");
        campo.setEditable(false);
        campo.setMaxWidth(Double.MAX_VALUE);

        VBox conteudo = new VBox(10,
            new Label("Recurso em desenvolvimento:"), campo);
        conteudo.setMinWidth(280);

        Alert alerta = new Alert(Alert.AlertType.INFORMATION);
        alerta.setTitle("Indisponível");
        alerta.setHeaderText("Recurso indisponível");
        alerta.getDialogPane().setContent(conteudo);
        alerta.showAndWait();
    }
}

package loginsystem;

import javafx.application.Application;
import javafx.application.Platform;
import javafx.stage.Stage;
import loginsystem.database.ConexaoBD;
import loginsystem.ui.TelaLogin;
import loginsystem.util.Alertas;

public class Main extends Application {

    @Override
    public void start(Stage primaryStage) {
        new TelaLogin(primaryStage).mostrar();

        // Testa o MySQL em segundo plano e avisa já na abertura se estiver fora do ar
        Thread teste = new Thread(() -> {
            String erro = ConexaoBD.diagnosticarConexao();
            if (erro != null) {
                Platform.runLater(() -> Alertas.mostrarErroBanco(erro));
            }
        });
        teste.setDaemon(true);
        teste.start();
    }

    public static void main(String[] args) {
        launch(args);
    }
}

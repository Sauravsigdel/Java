package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class label extends Frame {
    public label() {


        setTitle("Title label");

        setSize(400,400);
        setLayout(null);
        setVisible(true);

        Label label = new Label("Hello Friend");
        label.setBounds(20,90,150,30);
        
        add(label);

        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent e) {
                dispose();
                System.exit(0);
            }
        });

        setVisible(true);
    }

    public static void main(String[] args) {

        new label();
    }
}
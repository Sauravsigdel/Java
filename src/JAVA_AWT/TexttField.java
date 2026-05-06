package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class TexttField extends Frame {
    public TexttField() {

        setTitle("Title text");
        setSize(400, 300);
        setLayout(null);

        TextField textField = new TextField("This is Text field");
        textField.setBackground(Color.RED);
        textField.setForeground(Color.WHITE);
        textField.setBounds(20, 90, 150, 30);
        add(textField);



        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent e) {
                dispose();
                System.exit(0);
            }
        });

        setVisible(true);
    }

    public static void main(String[] args) {

        new TexttField();
    }
}
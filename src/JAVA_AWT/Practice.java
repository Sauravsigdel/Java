package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class Practice extends Frame {
    public Practice() {

        setTitle("This is Practice Problem 1");
        setSize(400, 300);
        setLayout(new FlowLayout());

        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent e) {
                dispose();
                System.exit(0);
            }
        });

        setVisible(true);
    }

    public static void main(String[] args) {

        new Practice();
    }
}
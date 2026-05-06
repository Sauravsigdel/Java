package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class frame extends Frame {
    public frame() {

        setTitle("My AWT App");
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

        new frame();
    }
}
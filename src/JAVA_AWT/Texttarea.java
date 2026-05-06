package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class Texttarea extends Frame {
    public Texttarea() {

        setSize(400, 300);
        setLayout(null);
        setTitle("Title Texttarea");

        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent e) {
                dispose();
                System.exit(0);
            }

            public void windowOpened(WindowEvent e) { //This is used to perform actions when the window is opened
              System.out.println("Window opened");
            }
        });

        TextArea textArea = new TextArea("This is Text area");
        textArea.setBackground(Color.YELLOW);
        textArea.setForeground(Color.BLUE);
        textArea.setBounds(20, 90, 150, 100);
        add(textArea);

        setVisible(true);
    }

    public static void main(String[] args) {

        new Texttarea();
    }
}
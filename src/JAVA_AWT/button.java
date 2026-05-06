package JAVA_AWT;
import java.awt.*;
import java.awt.event.*;

public class button extends Frame {
    public button() {

        setTitle("Title button");
        setSize(400, 300);
        setLayout(null);

        Button button = new Button("Click me");
        button.setBounds(50, 120, 80, 30);
        add(button);
        button.setBackground(Color.red);
        button.setForeground(Color.white);
        button.setFont(new Font("Arial", Font.BOLD, 12));
        button.setCursor(new Cursor(Cursor.HAND_CURSOR));
        button.addMouseListener(new MouseAdapter() {
            public void mouseClicked(MouseEvent e) {
                button.setBackground(Color.blue);
            }
        });

        addWindowListener(new WindowAdapter() {
            public void windowClosing(WindowEvent e) {
                dispose();
                System.exit(0);
            }
        });

        setVisible(true);
    }

    public static void main(String[] args) {

        new button();
    }
}
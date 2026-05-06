package JAVA_SWING;
import java.awt.Color;

import javax.swing.*;

public class TextField extends JFrame {
    public TextField() {

        setSize(400, 300);
        setLayout(null);
        setTitle("Title Swing");
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);

         JLabel lbl = new JLabel("Hello Friend");
        lbl.setBounds(20, 50, 150, 30);

        JTextField txtfield = new JTextField("This is Text field");
        txtfield.setBounds(20, 90, 150, 30);
        txtfield.setBackground(Color.BLUE);
        txtfield.setForeground(Color.WHITE);
        add(txtfield);

        add(lbl);
        setVisible(true); // This is for making the frame visible, it should be called after adding all components to the frame.
    }

    public static void main(String[] args) {
        // SwingUtilities.invokeLater(() -> new TextField());
        new TextField();
    }
}
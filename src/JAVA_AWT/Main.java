package JAVA_AWT;
import javax.swing.*;
import java.awt.*;

public class Main {
    public static void main(String[] args) {
        // Run GUI construction on the Event-Dispatching Thread for thread safety
        SwingUtilities.invokeLater(new Runnable() {
            public void run() {
                createAndShowGUI();
            }
        });
    }

    private static void createAndShowGUI() {
        // Create the main window
        JFrame frame = new JFrame("My First Swing Application");
        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        frame.setSize(400, 300);
        frame.setLocationRelativeTo(null); // Center the window

        // Set layout manager
        frame.setLayout(new BorderLayout());

        // Create a label
        JLabel label = new JLabel("Hello, AWT and Swing!", SwingConstants.CENTER);
        label.setFont(new Font("Serif", Font.BOLD, 24));
        
        // Create a button
        JButton button = new JButton("Click Me!");
        button.addActionListener(e -> {
            JOptionPane.showMessageDialog(frame, "Button was clicked!");
        });

        // Create a panel to hold the button
        JPanel buttonPanel = new JPanel();
        buttonPanel.add(button);

        // Add components to the frame
        frame.add(label, BorderLayout.CENTER);
        frame.add(buttonPanel, BorderLayout.SOUTH);

        // Display the window
        frame.setVisible(true);
    }
}

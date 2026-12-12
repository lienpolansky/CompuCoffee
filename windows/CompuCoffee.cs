// Keeps the PC awake until the window is closed.
using System;
using System.Drawing;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Windows.Forms;

[assembly: AssemblyTitle("CompuCoffee")]
[assembly: AssemblyProduct("CompuCoffee")]
[assembly: AssemblyVersion("1.0.0.0")]

static class CompuCoffee
{
    const uint ES_CONTINUOUS = 0x80000000;
    const uint ES_SYSTEM_REQUIRED = 0x00000001;
    const uint ES_DISPLAY_REQUIRED = 0x00000002;

    [DllImport("kernel32.dll")]
    static extern uint SetThreadExecutionState(uint esFlags);

    [STAThread]
    static void Main()
    {
        Application.EnableVisualStyles();
        Application.SetCompatibleTextRenderingDefault(false);

        bool awake = SetThreadExecutionState(
            ES_CONTINUOUS | ES_SYSTEM_REQUIRED | ES_DISPLAY_REQUIRED) != 0;
        if (!awake)
        {
            MessageBox.Show("Windows refused the keep-awake request.", "CompuCoffee",
                MessageBoxButtons.OK, MessageBoxIcon.Error);
            return;
        }

        using (Form form = BuildForm())
            Application.Run(form);

        SetThreadExecutionState(ES_CONTINUOUS);
    }

    static Form BuildForm()
    {
        Form form = new Form();
        form.Text = "CompuCoffee";
        form.ClientSize = new Size(300, 290);
        form.StartPosition = FormStartPosition.CenterScreen;
        form.FormBorderStyle = FormBorderStyle.FixedSingle;
        form.MaximizeBox = false;
        form.Icon = Icon.ExtractAssociatedIcon(Application.ExecutablePath);

        PictureBox cup = new PictureBox();
        cup.Image = Image.FromStream(
            Assembly.GetExecutingAssembly().GetManifestResourceStream("icon.png"));
        cup.SizeMode = PictureBoxSizeMode.Zoom;
        cup.SetBounds(80, 15, 140, 140);
        form.Controls.Add(cup);

        Label status = new Label();
        status.Text = "CompuCoffee is ACTIVE\nYour PC will stay awake.";
        status.Font = new Font("Segoe UI", 11);
        status.TextAlign = ContentAlignment.MiddleCenter;
        status.SetBounds(10, 160, 280, 55);
        form.Controls.Add(status);

        Button stop = new Button();
        stop.Text = "Stop Keep-Awake";
        stop.Font = new Font("Segoe UI", 10);
        stop.SetBounds(70, 228, 160, 40);
        stop.Click += delegate { form.Close(); };
        form.Controls.Add(stop);
        form.AcceptButton = stop;
        return form;
    }
}

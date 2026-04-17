using System;
using System.Windows.Forms;

namespace AchillesClinic
{
    public partial class MainForm : Form
    {
        public MainForm()
        {
            InitializeComponent();
        }

        private void MainForm_Load(object sender, EventArgs e)
        {
            this.Text = $"Главное меню - {AppSession.CurrentFullName}";
            ApplyRoleRestrictions();
        }

        private void ApplyRoleRestrictions()
        {
            if (AppSession.CurrentRoleID == 2) // Ветеринарный врач
            {
                btnWarehouse.Visible = false;
                btnUsers.Visible = false;
            }
            else if (AppSession.CurrentRoleID == 3) // Администратор
            {
                btnWarehouse.Visible = false;
                btnUsers.Visible = false;
            }
        }

        private void BtnPatients_Click(object sender, EventArgs e)
        {
            new PatientsForm().ShowDialog();
        }

        private void MainForm_FormClosed(object sender, FormClosedEventArgs e)
        {
            Application.Exit();
        }
    }
}
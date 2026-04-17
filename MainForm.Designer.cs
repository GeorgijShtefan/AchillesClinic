namespace AchillesClinic
{
    partial class MainForm
    {
        private System.ComponentModel.IContainer components = null;
        private System.Windows.Forms.Label lblWelcome;
        private System.Windows.Forms.Button btnPatients;
        private System.Windows.Forms.Button btnWarehouse;
        private System.Windows.Forms.Button btnUsers;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null)) { components.Dispose(); }
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.lblWelcome = new System.Windows.Forms.Label();
            this.btnPatients = new System.Windows.Forms.Button();
            this.btnWarehouse = new System.Windows.Forms.Button();
            this.btnUsers = new System.Windows.Forms.Button();
            this.SuspendLayout();

            // lblWelcome
            this.lblWelcome.AutoSize = true;
            this.lblWelcome.Font = new System.Drawing.Font("Arial", 12F, System.Drawing.FontStyle.Bold);
            this.lblWelcome.Location = new System.Drawing.Point(80, 20);
            this.lblWelcome.Name = "lblWelcome";
            this.lblWelcome.Text = "Добро пожаловать в систему!";

            // btnPatients
            this.btnPatients.Location = new System.Drawing.Point(100, 70);
            this.btnPatients.Name = "btnPatients";
            this.btnPatients.Size = new System.Drawing.Size(180, 40);
            this.btnPatients.Text = "Пациенты (CRUD)";
            this.btnPatients.Click += new System.EventHandler(this.BtnPatients_Click);

            // btnWarehouse
            this.btnWarehouse.Location = new System.Drawing.Point(100, 120);
            this.btnWarehouse.Name = "btnWarehouse";
            this.btnWarehouse.Size = new System.Drawing.Size(180, 40);
            this.btnWarehouse.Text = "Склад";

            // btnUsers
            this.btnUsers.Location = new System.Drawing.Point(100, 170);
            this.btnUsers.Name = "btnUsers";
            this.btnUsers.Size = new System.Drawing.Size(180, 40);
            this.btnUsers.Text = "Пользователи";

            // MainForm
            this.ClientSize = new System.Drawing.Size(384, 261);
            this.Controls.Add(this.btnUsers);
            this.Controls.Add(this.btnWarehouse);
            this.Controls.Add(this.btnPatients);
            this.Controls.Add(this.lblWelcome);
            this.Name = "MainForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Главное меню";
            this.FormClosed += new System.Windows.Forms.FormClosedEventHandler(this.MainForm_FormClosed);
            this.Load += new System.EventHandler(this.MainForm_Load);
            this.ResumeLayout(false);
            this.PerformLayout();
        }
    }
}
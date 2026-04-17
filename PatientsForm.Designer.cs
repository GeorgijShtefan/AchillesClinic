namespace AchillesClinic
{
    partial class PatientsForm
    {
        private System.ComponentModel.IContainer components = null;
        private System.Windows.Forms.DataGridView dgv;
        private System.Windows.Forms.TextBox txtId, txtOwner, txtPet, txtSpecies, txtBreed;
        private System.Windows.Forms.DateTimePicker dtpBirth;
        private System.Windows.Forms.Button btnAdd, btnEdit, btnDelete;
        private System.Windows.Forms.Label lblId, lblOwner, lblPet, lblSpecies, lblBreed, lblBirth;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null)) { components.Dispose(); }
            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.dgv = new System.Windows.Forms.DataGridView();
            this.txtId = new System.Windows.Forms.TextBox();
            this.txtOwner = new System.Windows.Forms.TextBox();
            this.txtPet = new System.Windows.Forms.TextBox();
            this.txtSpecies = new System.Windows.Forms.TextBox();
            this.txtBreed = new System.Windows.Forms.TextBox();
            this.dtpBirth = new System.Windows.Forms.DateTimePicker();
            this.btnAdd = new System.Windows.Forms.Button();
            this.btnEdit = new System.Windows.Forms.Button();
            this.btnDelete = new System.Windows.Forms.Button();
            this.lblId = new System.Windows.Forms.Label();
            this.lblOwner = new System.Windows.Forms.Label();
            this.lblPet = new System.Windows.Forms.Label();
            this.lblSpecies = new System.Windows.Forms.Label();
            this.lblBreed = new System.Windows.Forms.Label();
            this.lblBirth = new System.Windows.Forms.Label();
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).BeginInit();
            this.SuspendLayout();

            // dgv
            this.dgv.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgv.Location = new System.Drawing.Point(20, 20);
            this.dgv.Name = "dgv";
            this.dgv.ReadOnly = true;
            this.dgv.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
            this.dgv.Size = new System.Drawing.Size(740, 250);
            this.dgv.CellClick += new System.Windows.Forms.DataGridViewCellEventHandler(this.Dgv_CellClick);

            // Labels & TextBoxes row 1
            this.lblId.Location = new System.Drawing.Point(20, 290); this.lblId.Text = "ID:"; this.lblId.AutoSize = true;
            this.txtId.Location = new System.Drawing.Point(60, 287); this.txtId.ReadOnly = true; this.txtId.Size = new System.Drawing.Size(50, 20);

            this.lblOwner.Location = new System.Drawing.Point(120, 290); this.lblOwner.Text = "Владелец:"; this.lblOwner.AutoSize = true;
            this.txtOwner.Location = new System.Drawing.Point(190, 287); this.txtOwner.Size = new System.Drawing.Size(150, 20);

            this.lblPet.Location = new System.Drawing.Point(360, 290); this.lblPet.Text = "Кличка:"; this.lblPet.AutoSize = true;
            this.txtPet.Location = new System.Drawing.Point(420, 287); this.txtPet.Size = new System.Drawing.Size(100, 20);

            // Labels & TextBoxes row 2
            this.lblSpecies.Location = new System.Drawing.Point(20, 330); this.lblSpecies.Text = "Вид:"; this.lblSpecies.AutoSize = true;
            this.txtSpecies.Location = new System.Drawing.Point(60, 327); this.txtSpecies.Size = new System.Drawing.Size(100, 20);

            this.lblBreed.Location = new System.Drawing.Point(180, 330); this.lblBreed.Text = "Порода:"; this.lblBreed.AutoSize = true;
            this.txtBreed.Location = new System.Drawing.Point(240, 327); this.txtBreed.Size = new System.Drawing.Size(100, 20);

            this.lblBirth.Location = new System.Drawing.Point(360, 330); this.lblBirth.Text = "Дата рожд.:"; this.lblBirth.AutoSize = true;
            this.dtpBirth.Location = new System.Drawing.Point(440, 327); this.dtpBirth.Format = System.Windows.Forms.DateTimePickerFormat.Short; this.dtpBirth.Size = new System.Drawing.Size(120, 20);

            // Buttons
            this.btnAdd.Location = new System.Drawing.Point(20, 380); this.btnAdd.Size = new System.Drawing.Size(100, 30); this.btnAdd.Text = "Добавить"; this.btnAdd.Click += new System.EventHandler(this.BtnAdd_Click);
            this.btnEdit.Location = new System.Drawing.Point(130, 380); this.btnEdit.Size = new System.Drawing.Size(100, 30); this.btnEdit.Text = "Изменить"; this.btnEdit.Click += new System.EventHandler(this.BtnEdit_Click);
            this.btnDelete.Location = new System.Drawing.Point(240, 380); this.btnDelete.Size = new System.Drawing.Size(100, 30); this.btnDelete.Text = "Удалить"; this.btnDelete.Click += new System.EventHandler(this.BtnDelete_Click);

            // PatientsForm
            this.ClientSize = new System.Drawing.Size(784, 441);
            this.Controls.Add(this.btnDelete); this.Controls.Add(this.btnEdit); this.Controls.Add(this.btnAdd);
            this.Controls.Add(this.dtpBirth); this.Controls.Add(this.lblBirth);
            this.Controls.Add(this.txtBreed); this.Controls.Add(this.lblBreed);
            this.Controls.Add(this.txtSpecies); this.Controls.Add(this.lblSpecies);
            this.Controls.Add(this.txtPet); this.Controls.Add(this.lblPet);
            this.Controls.Add(this.txtOwner); this.Controls.Add(this.lblOwner);
            this.Controls.Add(this.txtId); this.Controls.Add(this.lblId);
            this.Controls.Add(this.dgv);
            this.Name = "PatientsForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Управление пациентами";
            this.Load += new System.EventHandler(this.PatientsForm_Load);
            ((System.ComponentModel.ISupportInitialize)(this.dgv)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();
        }
    }
}
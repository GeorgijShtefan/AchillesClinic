using System;
using System.Data;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace AchillesClinic
{
    public partial class PatientsForm : Form
    {
        public PatientsForm()
        {
            InitializeComponent();
        }

        private void PatientsForm_Load(object sender, EventArgs e)
        {
            LoadData();
        }

        private void LoadData()
        {
            string query = "SELECT PatientID, OwnerName, PetName, Species, Breed, BirthDate FROM Patients;";
            using (MySqlConnection conn = DBConnection.GetConnection())
            {
                MySqlDataAdapter adapter = new MySqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                dgv.DataSource = dt;
            }
        }

        private void Dgv_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex >= 0)
            {
                DataGridViewRow row = dgv.Rows[e.RowIndex];
                txtId.Text = row.Cells["PatientID"].Value.ToString();
                txtOwner.Text = row.Cells["OwnerName"].Value.ToString();
                txtPet.Text = row.Cells["PetName"].Value.ToString();
                txtSpecies.Text = row.Cells["Species"].Value.ToString();
                txtBreed.Text = row.Cells["Breed"].Value.ToString();
                if (row.Cells["BirthDate"].Value != DBNull.Value)
                    dtpBirth.Value = Convert.ToDateTime(row.Cells["BirthDate"].Value);
            }
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            string query = "INSERT INTO Patients (OwnerName, PetName, Species, Breed, BirthDate) VALUES (@owner, @pet, @species, @breed, @birthDate);";
            using (MySqlConnection conn = DBConnection.GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@owner", txtOwner.Text);
                cmd.Parameters.AddWithValue("@pet", txtPet.Text);
                cmd.Parameters.AddWithValue("@species", txtSpecies.Text);
                cmd.Parameters.AddWithValue("@breed", txtBreed.Text);
                cmd.Parameters.AddWithValue("@birthDate", dtpBirth.Value);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            LoadData();
            MessageBox.Show("Пациент добавлен!", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }

        private void BtnEdit_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtId.Text)) return;
            string query = "UPDATE Patients SET OwnerName=@owner, PetName=@pet, Species=@species, Breed=@breed, BirthDate=@birthDate WHERE PatientID=@id;";
            using (MySqlConnection conn = DBConnection.GetConnection())
            using (MySqlCommand cmd = new MySqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@id", txtId.Text);
                cmd.Parameters.AddWithValue("@owner", txtOwner.Text);
                cmd.Parameters.AddWithValue("@pet", txtPet.Text);
                cmd.Parameters.AddWithValue("@species", txtSpecies.Text);
                cmd.Parameters.AddWithValue("@breed", txtBreed.Text);
                cmd.Parameters.AddWithValue("@birthDate", dtpBirth.Value);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
            LoadData();
            MessageBox.Show("Данные изменены!", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtId.Text)) return;
            if (MessageBox.Show("Удалить пациента?", "Удаление", MessageBoxButtons.YesNo, MessageBoxIcon.Warning) == DialogResult.Yes)
            {
                string query = "DELETE FROM Patients WHERE PatientID=@id;";
                using (MySqlConnection conn = DBConnection.GetConnection())
                using (MySqlCommand cmd = new MySqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", txtId.Text);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData();
                MessageBox.Show("Пациент удален!", "Успех", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
        }
    }
}
using System;
using System.Windows.Forms;
using MySql.Data.MySqlClient;

namespace AchillesClinic
{
    public partial class LoginForm : Form
    {
        public LoginForm()
        {
            InitializeComponent();
        }

        private void BtnLogin_Click(object sender, EventArgs e)
        {
            string query = "SELECT EmployeeID, RoleID, FullName, PasswordHash, Salt FROM Employees WHERE Login = @login;";
            using (MySqlConnection conn = DBConnection.GetConnection())
            {
                using (MySqlCommand cmd = new MySqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@login", txtLogin.Text.Trim());
                    conn.Open();
                    using (MySqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string storedHash = reader["PasswordHash"].ToString();
                            string storedSalt = reader["Salt"].ToString();
                            string computedHash = PasswordHasher.HashPassword(txtPassword.Text, storedSalt);

                            if (computedHash == storedHash)
                            {
                                AppSession.CurrentEmployeeID = Convert.ToInt32(reader["EmployeeID"]);
                                AppSession.CurrentRoleID = Convert.ToInt32(reader["RoleID"]);
                                AppSession.CurrentFullName = reader["FullName"].ToString();

                                MainForm mainForm = new MainForm();
                                mainForm.Show();
                                this.Hide();
                                return;
                            }
                        }
                    }
                }
            }
            MessageBox.Show("Неверный логин или пароль!", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
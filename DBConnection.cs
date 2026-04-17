using System.Configuration;
using MySql.Data.MySqlClient;

namespace AchillesClinic
{
    public static class DBConnection
    {
        private static readonly string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

        public static MySqlConnection GetConnection()
        {
            return new MySqlConnection(connectionString);
        }
    }
}
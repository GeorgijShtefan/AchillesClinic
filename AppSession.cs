namespace AchillesClinic
{
    public static class AppSession
    {
        public static int CurrentEmployeeID { get; set; }
        public static int CurrentRoleID { get; set; }
        public static string CurrentFullName { get; set; }

        public static void ClearSession()
        {
            CurrentEmployeeID = 0;
            CurrentRoleID = 0;
            CurrentFullName = null;
        }
    }
}
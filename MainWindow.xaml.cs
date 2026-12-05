using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Windows;

namespace ShoeStore
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            LoadUsers();
        }

        private void LoadUsers()
        {
            try
            {
                using (var db = new DBContext())
                {
                    var users = db.Users
                        .Include(u => u.RoleNavigation)
                        .OrderBy(u => u.Login)
                        .ToList();

                    LoginBox.ItemsSource = users;

                    if (users.Count > 0)
                    {
                        LoginBox.SelectedIndex = 0;
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить список пользователей");
            }
        }

        private void Login_Click(object sender, RoutedEventArgs e)
        {
            if (LoginBox.SelectedItem is not User user)
            {
                MessageBox.Show("Выберите пользователя из списка");
                return;
            }

            try
            {
                var catalogWindow = new CatalogWindow(user);
                catalogWindow.Show();
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть каталог");
            }
        }

        private void Guest_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var catalogWindow = new CatalogWindow(null);
                catalogWindow.Show();
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть каталог в режиме гостя");
            }
        }
    }
}

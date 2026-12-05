using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Media;

namespace ShoeStore
{
    public class OrderCard
    {
        public int Id { get; set; }
        public int Number { get; set; }
        public string DateText { get; set; } = "";
        public string Client { get; set; } = "";
        public string ItemsText { get; set; } = "";
        public string TotalText { get; set; } = "";
        public bool IsAdmin { get; set; }
    }
    public partial class OrdersWindow : Window
    {
        private readonly User _currentUser;

        public OrdersWindow(User currentUser)
        {
            InitializeComponent();

            _currentUser = currentUser;

            //создавать заказы могут менеджер и администратор
            if (_currentUser.Role == 1 || _currentUser.Role == 2)
            {
                AddOrderBtn.Visibility = Visibility.Visible;
            }

            LoadOrders();
        }

        private void LoadOrders()
        {
            try
            {
                using (var db = new DBContext())
                {
                    var orders = db.Orders.OrderByDescending(o => o.Date).ToList();
                    var cards = new List<object>();

                    foreach (var o in orders)
                    {
                        //находим клиента
                        var user = db.Users.FirstOrDefault(u => u.Id == o.User);
                        string clientFio = user != null ? user.Fio : "Неизвестный клиент";

                        //находим все позиции заказа и считаем сумму
                        var items = db.Orderitems.Where(i => i.Order == o.Id).ToList();
                        decimal total = 0;
                        foreach (var item in items)
                        {
                            total += item.Price * item.Quantity;
                        }

                        cards.Add(new
                        {
                            Id = o.Id,
                            Number = o.Number,
                            DateText = o.Date.ToString("dd.MM.yyyy"),
                            Client = clientFio,
                            ItemsText = "Товарных позиций: " + items.Count,
                            TotalText = total.ToString("N2") + " руб.",
                            IsAdmin = _currentUser.Role == 1 || _currentUser.Role == 2
                        });
                    }

                    OrdersList.ItemsSource = cards;
                    EmptyText.Visibility = cards.Count == 0 ? Visibility.Visible : Visibility.Collapsed;

                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить заказы");
            }
        }

        private void OrdersList_MouseDoubleClick(object sender, MouseButtonEventArgs e)
        {
            if (OrdersList.SelectedItem == null)
            {
                return;
            }

            dynamic selected = OrdersList.SelectedItem;
            int orderId = selected.Id;

            try
            {
                var orderWindow = new OrderWindow(orderId, _currentUser);
                orderWindow.Owner = this;
                orderWindow.ShowDialog();
                LoadOrders();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть заказ");
            }
        }


        private void AddOrderBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var orderWindow = new OrderWindow(null, _currentUser);
                orderWindow.Owner = this;

                if (orderWindow.ShowDialog() == true)
                {
                    LoadOrders();
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось создать заказ");
            }
        }

        private void DeleteOrder_Click(object sender, RoutedEventArgs e)
        {
            if (_currentUser.Role != 1 && _currentUser.Role != 2)
            {
                MessageBox.Show("Удалять заказы могут только администратор и менеджер");
                return;
            }

            Button btn = sender as Button;
            if (btn == null || btn.Tag == null)
            {
                return;
            }

            int orderId = (int)btn.Tag;

            if (MessageBox.Show("Удалить заказ? Товары вернутся на склад.", "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question) != MessageBoxResult.Yes)
            {
                return;
            }

            try
            {
                using (var db = new DBContext())
                {
                    var order = db.Orders.FirstOrDefault(o => o.Id == orderId);
                    if (order == null)
                    {
                        return;
                    }

                    //возвращаем товар на склад
                    var items = db.Orderitems.Where(i => i.Order == order.Id).ToList();
                    foreach (var item in items)
                    {
                        var stock = db.Stocks.FirstOrDefault(s => s.Product == item.Product && s.Size == item.Size);
                        if (stock != null)
                        {
                            stock.QuantityAvailable += item.Quantity;
                        }
                        db.Orderitems.Remove(item);
                    }

                    db.Orders.Remove(order);
                    db.SaveChanges();
                }

                MessageBox.Show("Заказ удалён.", "Готово", MessageBoxButton.OK, MessageBoxImage.Information);
                LoadOrders();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось удалить заказ: " + ex.Message, "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}

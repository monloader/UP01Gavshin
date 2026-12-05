using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;

namespace ShoeStore
{

    public class CartRow
    {
        public string ProductName { get; set; } = "";
        public string DeveloperName { get; set; } = "";
        public string SizeText { get; set; } = "";
        public string QuantityText { get; set; } = "";
        public string PriceText { get; set; } = "";
        public string SumText { get; set; } = "";
    }
    public partial class CartWindow : Window
    {
        private User _currentUser;
        private List<CartItem> _cart;

        public CartWindow(User currentUser, List<CartItem> cart)
        {
            InitializeComponent();

            _currentUser = currentUser;
            _cart = cart;

            LoadCart();
        }

        private void LoadCart()
        {
            try
            {
                var items = new List<object>();
                decimal total = 0;

                using (var db = new DBContext())
                {
                    foreach (var cartItem in _cart)
                    {
                        var product = db.Products
                            .Include(p => p.DeveloperNavigation)
                            .FirstOrDefault(p => p.Id == cartItem.ProductId);

                        var size = db.Sizes.FirstOrDefault(s => s.Id == cartItem.SizeId);

                        string productName = "Товар удалён из каталога";
                        string developerName = "—";
                        if (product != null)
                        {
                            productName = product.Product1;
                            developerName = product.DeveloperNavigation.Name;
                        }

                        string sizeText = "—";
                        if (size != null)
                        {
                            sizeText = size.Size1.ToString("0.#");
                        }

                        decimal sum = cartItem.Price * cartItem.Quantity;
                        total += sum;

                        items.Add(new
                        {
                            ProductName = productName,
                            DeveloperName = developerName,
                            SizeText = "Размер: " + sizeText,
                            QuantityText = "Количество: " + cartItem.Quantity,
                            PriceText = cartItem.Price.ToString("N2") + " руб.",
                            SumText = sum.ToString("N2") + " руб."
                        });
                    }
                }

                CartList.ItemsSource = items;
                TotalText.Text = total.ToString("N2") + " руб.";

                if (items.Count == 0)
                {
                    EmptyText.Visibility = Visibility.Visible;
                }
                else
                {
                    EmptyText.Visibility = Visibility.Collapsed;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить корзину");
            }
        }

        private void RemoveBtn_Click(object sender, RoutedEventArgs e)
        {
            int index = CartList.SelectedIndex;

            if (index < 0 || index >= _cart.Count)
            {
                MessageBox.Show("Выберите позицию, которую нужно удалить");
                return;
            }

            _cart.RemoveAt(index);
            LoadCart();
        }

        private void ClearBtn_Click(object sender, RoutedEventArgs e)
        {
            if (_cart.Count == 0)
            {
                return;
            }

            var result = MessageBox.Show("Удалить все товары из корзины?");

            if (result == MessageBoxResult.Yes)
            {
                _cart.Clear();
                LoadCart();
            }
        }

        private void CheckoutBtn_Click(object sender, RoutedEventArgs e)
        {
            if (_cart.Count == 0)
            {
                MessageBox.Show("Корзина пуста");
                return;
            }

            if (MessageBox.Show("Подтвердить оформление заказа?", "Подтверждение",
                MessageBoxButton.YesNo, MessageBoxImage.Question) != MessageBoxResult.Yes)
            {
                return;
            }

            try
            {
                using (var db = new DBContext())
                {
                    int lastNumber = 0;
                    foreach (var o in db.Orders)
                    {
                        if (o.Number > lastNumber)
                        {
                            lastNumber = o.Number;
                        }
                    }

                    Order order = new Order();
                    order.Number = lastNumber + 1;
                    order.Date = DateOnly.FromDateTime(DateTime.Now);
                    order.User = _currentUser.Id;
                    db.Orders.Add(order);

                    //проверяем остаток, добавляем позицию в заказ и списываем со склада
                    foreach (var cartItem in _cart)
                    {
                        var stock = db.Stocks.FirstOrDefault(s =>
                            s.Product == cartItem.ProductId && s.Size == cartItem.SizeId);

                        if (stock == null || stock.QuantityAvailable < cartItem.Quantity)
                        {
                            MessageBox.Show("Недостаточно товара на складе");
                            return;
                        }

                        Orderitem newItem = new Orderitem();
                        newItem.OrderNavigation = order;
                        newItem.Product = cartItem.ProductId;
                        newItem.Size = cartItem.SizeId;
                        newItem.Quantity = cartItem.Quantity;
                        newItem.Price = cartItem.Price;
                        db.Orderitems.Add(newItem);

                        stock.QuantityAvailable -= cartItem.Quantity;
                    }

                    db.SaveChanges();

                    MessageBox.Show("Заказ " + order.Number + " успешно оформлен");

                    _cart.Clear();
                    DialogResult = true;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось оформить заказ");
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}

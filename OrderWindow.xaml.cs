using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;

namespace ShoeStore
{
    public partial class OrderWindow : Window
    {
        private int? _orderId;
        private User _currentUser;
        private bool _canEdit;

        private List<CartItem> _items = new List<CartItem>();
        private List<CartItem> _originalItems = new List<CartItem>();

        public OrderWindow(int? orderId, User currentUser)
        {
            InitializeComponent();

            _orderId = orderId;
            _currentUser = currentUser;
            _canEdit = !_orderId.HasValue || _currentUser.Role == 1;

            LoadClients();

            if (_orderId.HasValue)
            {
                LoadOrder();
            }
            else
            {
                OrderDatePicker.SelectedDate = DateTime.Today;
            }

            if (!_canEdit)
            {
                ClientBox.IsEnabled = false;
                OrderDatePicker.IsEnabled = false;
                AddItemBtn.Visibility = Visibility.Collapsed;
                RemoveItemBtn.Visibility = Visibility.Collapsed;
                SaveBtn.Visibility = Visibility.Collapsed;
            }

            RefreshItems();
        }

        private void LoadClients()
        {
            try
            {
                using (var db = new DBContext())
                {
                    //заказ оформляется на клиента
                    var users = db.Users.Where(u => u.Role == 3).OrderBy(u => u.Fio).ToList();
                    ClientBox.ItemsSource = users;

                    if (users.Count > 0)
                    {
                        ClientBox.SelectedIndex = 0;
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить список клиентов");
            }
        }

        private void LoadOrder()
        {
            try
            {
                using (var db = new DBContext())
                {
                    var order = db.Orders.FirstOrDefault(o => o.Id == _orderId.Value);
                    if (order == null)
                    {
                        Close();
                        return;
                    }

                    ClientBox.SelectedValue = order.User;
                    OrderDatePicker.SelectedDate = order.Date.ToDateTime(TimeOnly.MinValue);

                    var orderItems = db.Orderitems.Where(i => i.Order == order.Id).ToList();
                    foreach (var i in orderItems)
                    {
                        _items.Add(new CartItem { ProductId = i.Product, SizeId = i.Size, Quantity = i.Quantity, Price = i.Price });
                        _originalItems.Add(new CartItem { ProductId = i.Product, SizeId = i.Size, Quantity = i.Quantity, Price = i.Price });
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка загрузки заказа");
            }
        }

        private void RefreshItems()
        {
            try
            {
                var rows = new List<object>();
                decimal total = 0;

                using (var db = new DBContext())
                {
                    foreach (var item in _items)
                    {
                        var product = db.Products.Include(p => p.DeveloperNavigation).FirstOrDefault(p => p.Id == item.ProductId);
                        var size = db.Sizes.FirstOrDefault(s => s.Id == item.SizeId);

                        decimal sum = item.Price * item.Quantity;
                        total += sum;

                        rows.Add(new
                        {
                            ProductName = product.Product1,
                            DeveloperName = product.DeveloperNavigation.Name,
                            SizeText = "Размер: " + size.Size1,
                            QuantityText = "Количество: " + item.Quantity,
                            PriceText = item.Price.ToString("N2") + " руб.",
                            SumText = sum.ToString("N2") + " руб."
                        });
                    }
                }

                ItemsList.ItemsSource = rows;
                TotalText.Text = total.ToString("N2") + " руб.";

                if (rows.Count == 0)
                {
                    EmptyText.Visibility = Visibility.Visible;
                    RemoveItemBtn.IsEnabled = false;
                }
                else
                {
                    EmptyText.Visibility = Visibility.Collapsed;
                    RemoveItemBtn.IsEnabled = true;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка отображения позиций");
            }
        }

        private void AddItemBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var catalogWindow = new CatalogWindow(_currentUser, true);
                catalogWindow.Owner = this;
                if (catalogWindow.ShowDialog() != true) return;

                var productWindow = new ProductWindow(catalogWindow.SelectedProductId, null, null, true);
                productWindow.Owner = this;
                if (productWindow.ShowDialog() != true) return;

                int productId = catalogWindow.SelectedProductId;
                int sizeId = productWindow.SelectedSizeId;

                var existing = _items.FirstOrDefault(i => i.ProductId == productId && i.SizeId == sizeId);
                if (existing != null)
                {
                    existing.Quantity += productWindow.SelectedQuantity;
                }
                else
                {
                    _items.Add(new CartItem
                    {
                        ProductId = productId,
                        SizeId = sizeId,
                        Quantity = productWindow.SelectedQuantity,
                        Price = productWindow.SelectedPrice
                    });
                }

                RefreshItems();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка добавления товара");
            }
        }

        private void RemoveItemBtn_Click(object sender, RoutedEventArgs e)
        {
            int index = ItemsList.SelectedIndex;

            if (index < 0 || index >= _items.Count)
            {
                MessageBox.Show("Выберите позицию, которую нужно удалить");
                return;
            }

            _items.RemoveAt(index);
            RefreshItems();
        }

        private void ItemsList_MouseDoubleClick(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (!_canEdit || ItemsList.SelectedItem == null)
            {
                return;
            }

            try
            {
                //открываем каталог для выбора товара
                var catalogWindow = new CatalogWindow(_currentUser, true);
                catalogWindow.Owner = this;
                if (catalogWindow.ShowDialog() != true)
                {
                    return;
                }

                //открываем карточку товара
                var productWindow = new ProductWindow(catalogWindow.SelectedProductId, null, null, true);
                productWindow.Owner = this;
                if (productWindow.ShowDialog() != true)
                {
                    return;
                }

                //находим нужную позицию в  и обновляем 
                int count = 0;
                foreach (var item in _items)
                {
                    if (count == ItemsList.SelectedIndex)
                    {
                        item.ProductId = catalogWindow.SelectedProductId;
                        item.SizeId = productWindow.SelectedSizeId;
                        item.Quantity = productWindow.SelectedQuantity;
                        item.Price = productWindow.SelectedPrice;
                        break;
                    }
                    count++;
                }

                RefreshItems();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось изменить позицию заказа");
            }
        }

        private void SaveBtn_Click(object sender, RoutedEventArgs e)
        {
            if (ClientBox.SelectedValue == null || OrderDatePicker.SelectedDate == null || _items.Count == 0)
            {
                MessageBox.Show("Заполните клиента, дату и добавьте товары");
                return;
            }

            try
            {
                using (var db = new DBContext())
                {
                    Order order;

                    if (_orderId.HasValue)
                    {
                        order = db.Orders.First(o => o.Id == _orderId.Value);
                        order.Date = DateOnly.FromDateTime(OrderDatePicker.SelectedDate.Value);
                        order.User = (int)ClientBox.SelectedValue;

                        //возвращаем на склад старые товары
                        var oldItems = db.Orderitems.Where(i => i.Order == order.Id).ToList();
                        foreach (var old in oldItems)
                        {
                            var stock = db.Stocks.FirstOrDefault(s => s.Product == old.Product && s.Size == old.Size);
                            if (stock != null)
                            {
                                stock.QuantityAvailable += old.Quantity;
                            }
                            db.Orderitems.Remove(old);
                        }
                    }
                    else
                    {
                        //находим максимальный номер заказа
                        int lastNumber = 0;
                        foreach (var o in db.Orders)
                        {
                            if (o.Number > lastNumber) lastNumber = o.Number;
                        }

                        order = new Order();
                        order.Number = lastNumber + 1;
                        order.Date = DateOnly.FromDateTime(OrderDatePicker.SelectedDate.Value);
                        order.User = (int)ClientBox.SelectedValue;
                        db.Orders.Add(order);
                    }

                    //проверяем наличие и списываем
                    foreach (var item in _items)
                    {
                        var stock = db.Stocks.FirstOrDefault(s => s.Product == item.ProductId && s.Size == item.SizeId);
                        if (stock == null || stock.QuantityAvailable < item.Quantity)
                        {
                            MessageBox.Show("Недостаточно товара на складе");
                            return; 
                        }

                        stock.QuantityAvailable -= item.Quantity;

                        Orderitem newItem = new Orderitem();
                        newItem.OrderNavigation = order;
                        newItem.Product = item.ProductId;
                        newItem.Size = item.SizeId;
                        newItem.Quantity = item.Quantity;
                        newItem.Price = item.Price;
                        db.Orderitems.Add(newItem);
                    }

                    db.SaveChanges();
                }

                MessageBox.Show("Заказ сохранён");
                DialogResult = true;
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при сохранении");
            }
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}

using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace ShoeStore
{
    public class CartItem
    {
        public int ProductId { get; set; }
        public int SizeId { get; set; }
        public int Quantity { get; set; }
        public decimal Price { get; set; }
    }
    public partial class CatalogWindow : Window
    {
        private User _currentUser;
        private bool _pickMode;
        private List<CartItem> _cart;

        private List<Product> _allProducts = new List<Product>();
        private List<int> _orderedLastMonth = new List<int>();

        public int SelectedProductId { get; private set; }

        public CatalogWindow(User currentUser, bool pickMode = false, List<CartItem> cart = null)
        {
            InitializeComponent();

            _currentUser = currentUser;
            _pickMode = pickMode;

            if (cart != null)
            {
                _cart = cart;
            }
            else
            {
                _cart = new List<CartItem>();
            }

            SetupHeader();
        }

        private void Window_Loaded(object sender, RoutedEventArgs e)
        {
            LoadData();
        }

        private void SetupHeader()
        {
            if (_currentUser != null)
            {
                FioText.Text = _currentUser.Fio;
            }
            else
            {
                FioText.Text = "Гость";
                FilterPanel.Visibility = Visibility.Collapsed;
            }

            if (_pickMode)
            {
                PageTitle.Text = "Выбор товара для заказа";
                CartBtn.Visibility = Visibility.Collapsed;
                OrdersBtn.Visibility = Visibility.Collapsed;
                BackBtn.Visibility = Visibility.Visible;
                LogoutBtn.Visibility = Visibility.Collapsed;
                return;
            }

            if (_currentUser != null && _currentUser.Role == 3)
            {
                CartBtn.Visibility = Visibility.Visible;
            }

            if (_currentUser != null && (_currentUser.Role == 1 || _currentUser.Role == 2))
            {
                OrdersBtn.Visibility = Visibility.Visible;
            }
        }

        private void LoadData()
        {
            try
            {
                using (var db = new DBContext())
                {
                    _allProducts = db.Products
                        .Include(p => p.DeveloperNavigation)
                        .Include(p => p.SubcategoryNavigation)
                            .ThenInclude(s => s.CategoryNavigation)
                        .Include(p => p.Stocks)
                            .ThenInclude(s => s.SizeNavigation)
                        .OrderBy(p => p.Id)
                        .ToList();

                    //выбираем границы прошлого месяца
                    DateOnly today = DateOnly.FromDateTime(DateTime.Now);
                    DateOnly monthStart = new DateOnly(today.Year, today.Month, 1);
                    DateOnly previousMonthStart = monthStart.AddMonths(-1);

                    //собираем товары которые заказывали в прошлом месяце
                    _orderedLastMonth.Clear();
                    var itemsLastMonth = db.Orderitems
                        .Where(oi => oi.OrderNavigation.Date >= previousMonthStart && oi.OrderNavigation.Date < monthStart).ToList();

                    foreach (var item in itemsLastMonth)
                    {
                        if (!_orderedLastMonth.Contains(item.Product))
                        {
                            _orderedLastMonth.Add(item.Product);
                        }
                    }

                    //заполнение категориями
                    var categories = db.Categories.OrderBy(c => c.Name).ToList();
                    var categoryList = new List<Category>();

                    Category allCat = new Category();
                    allCat.Id = 0;
                    allCat.Name = "Все категории";
                    categoryList.Add(allCat);

                    foreach (var cat in categories)
                    {
                        categoryList.Add(cat);
                    }

                    CategoryBox.ItemsSource = categoryList;
                    CategoryBox.SelectedIndex = 0;
                }

                LoadProducts();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить каталог");
            }
        }

        private void LoadProducts()
        {
            if (ProductsList == null || _allProducts.Count == 0)
            {
                return;
            }

            string search = SearchBox.Text.Trim().ToLower();
            int categoryId = 0;
            if (CategoryBox.SelectedValue != null)
            {
                categoryId = (int)CategoryBox.SelectedValue;
            }

            //фильтрация через цикл 
            List<Product> filteredList = new List<Product>();
            foreach (var p in _allProducts)
            {
                bool matchSearch = true;
                if (search != "")
                {
                    string name = p.Product1.ToLower();
                    string desc = p.Description.ToLower();
                    if (!name.Contains(search) && !desc.Contains(search))
                    {
                        matchSearch = false;
                    }
                }

                bool matchCategory = true;
                if (categoryId > 0)
                {
                    if (p.SubcategoryNavigation.Category != categoryId)
                    {
                        matchCategory = false;
                    }
                }

                if (matchSearch && matchCategory)
                {
                    filteredList.Add(p);
                }
            }

            //сортировка по цене
            if (SortBox.SelectedIndex == 1)
            {
                filteredList = filteredList.OrderBy(p => GetFinalPrice(p)).ToList();
            }
            else if (SortBox.SelectedIndex == 2)
            {
                filteredList = filteredList.OrderByDescending(p => GetFinalPrice(p)).ToList();
            }

            ProductsList.Items.Clear();

            foreach (var product in filteredList)
            {
                int totalQuantity = 0;
                foreach (var stock in product.Stocks)
                {
                    totalQuantity += stock.QuantityAvailable;
                }

                decimal finalPrice = GetFinalPrice(product);
                AddProductTile(product, totalQuantity, finalPrice);
            }

            if (filteredList.Count == 0)
            {
                EmptyText.Visibility = Visibility.Visible;
            }
            else
            {
                EmptyText.Visibility = Visibility.Collapsed;
            }
        }

        private decimal GetFinalPrice(Product product)
        {
            if (!_orderedLastMonth.Contains(product.Id))
            {
                return product.Price * 0.75m;
            }
            return product.Price;
        }

        private void AddProductTile(Product product, int totalQuantity, decimal finalPrice)
        {
            Border card = new Border();
            card.BorderBrush = Brushes.Black;
            card.BorderThickness = new Thickness(1);
            card.Margin = new Thickness(10, 5, 10, 5);
            card.Padding = new Thickness(8);
            card.MinHeight = 150;
            card.Uid = product.Id.ToString();
            card.MouseDown += MyImage_MouseDown;

            if (totalQuantity <= 3)
            {
                card.Background = new SolidColorBrush(Color.FromRgb(255, 128, 128));
            }
            else
            {
                card.Background = Brushes.White;
            }

            Grid layout = new Grid();

            layout.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(170) });
            layout.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });
            layout.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(170) });

            layout.RowDefinitions.Add(new RowDefinition { Height = GridLength.Auto });
            layout.RowDefinitions.Add(new RowDefinition { Height = GridLength.Auto });
            layout.RowDefinitions.Add(new RowDefinition { Height = GridLength.Auto });
            layout.RowDefinitions.Add(new RowDefinition { Height = GridLength.Auto });

            //изображение товара
            Border imageBorder = new Border();
            imageBorder.Width = 150;
            imageBorder.Height = 110;
            imageBorder.BorderBrush = Brushes.Gray;
            imageBorder.BorderThickness = new Thickness(1);
            imageBorder.Background = Brushes.White;
            imageBorder.VerticalAlignment = VerticalAlignment.Center;
            Grid.SetColumn(imageBorder, 0);
            Grid.SetRowSpan(imageBorder, 4);

            System.Windows.Controls.Image image = new System.Windows.Controls.Image();

            string imagePath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", product.Image);
            if (!File.Exists(imagePath))
            {
                imagePath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", "picture.png");
            }

            BitmapImage bitmap = new BitmapImage();
            bitmap.BeginInit();
            bitmap.UriSource = new Uri(imagePath);
            bitmap.EndInit();
            image.Source = bitmap;
            image.Width = 140;
            image.Height = 100;
            image.Stretch = Stretch.Uniform;
            image.Uid = product.Id.ToString();

            imageBorder.Child = image;
            layout.Children.Add(imageBorder);

            //отображение по макету
            Label labelTitle = new Label();
            labelTitle.Content = new TextBlock
            {
                Text = product.DeveloperNavigation.Name + " | " + product.Product1,
                FontSize = 18,
                TextWrapping = TextWrapping.Wrap,
                TextAlignment = TextAlignment.Center
            };
            labelTitle.HorizontalContentAlignment = HorizontalAlignment.Stretch;
            labelTitle.Padding = new Thickness(0);
            labelTitle.Margin = new Thickness(0, 0, 0, 4);
            labelTitle.IsHitTestVisible = false;
            Grid.SetColumn(labelTitle, 1);
            Grid.SetRow(labelTitle, 0);
            layout.Children.Add(labelTitle);

            TextBlock labelCategory = new TextBlock();
            labelCategory.Text = "Категория: " + product.SubcategoryNavigation.CategoryNavigation.Name;
            labelCategory.FontSize = 14;
            labelCategory.Margin = new Thickness(0, 1, 0, 0);
            labelCategory.IsHitTestVisible = false;
            Grid.SetColumn(labelCategory, 1);
            Grid.SetRow(labelCategory, 1);
            layout.Children.Add(labelCategory);

            TextBlock labelQuantity = new TextBlock();
            labelQuantity.Text = "Количество: " + (totalQuantity > 5 ? "много" : "мало");
            labelQuantity.FontSize = 14;
            labelQuantity.Margin = new Thickness(0, 1, 0, 0);
            labelQuantity.IsHitTestVisible = false;
            Grid.SetColumn(labelQuantity, 1);
            Grid.SetRow(labelQuantity, 2);
            layout.Children.Add(labelQuantity);

            TextBlock labelCompound = new TextBlock();
            labelCompound.Text = "Состав: " + product.Compound;
            labelCompound.FontSize = 14;
            labelCompound.TextWrapping = TextWrapping.Wrap;
            labelCompound.Margin = new Thickness(0, 1, 0, 0);
            labelCompound.IsHitTestVisible = false;
            Grid.SetColumn(labelCompound, 1);
            Grid.SetRow(labelCompound, 3);
            layout.Children.Add(labelCompound);

            //цена со скидкой
            TextBlock labelPrice = new TextBlock();
            labelPrice.Text = finalPrice.ToString("N2") + " руб.";
            labelPrice.FontSize = 22;
            labelPrice.FontWeight = FontWeights.Bold;
            labelPrice.HorizontalAlignment = HorizontalAlignment.Center;
            labelPrice.VerticalAlignment = VerticalAlignment.Center;
            labelPrice.IsHitTestVisible = false;
            Grid.SetColumn(labelPrice, 2);
            Grid.SetRowSpan(labelPrice, 4);
            layout.Children.Add(labelPrice);

            card.Child = layout;
            ProductsList.Items.Add(card);
        }

        private void MyImage_MouseDown(object sender, MouseButtonEventArgs e)
        {
            string uid = "";

            //проверка нажали ли на карточку
            if (sender is Border card)
            {
                uid = card.Uid;
            }
            else if (sender is Image img)
            {
                uid = img.Uid;
            }

            if (uid == "")
            {
                return;
            }

            int productId = int.Parse(uid);

            if (_pickMode)
            {
                SelectedProductId = productId;
                DialogResult = true;
                return;
            }

            try
            {
                List<CartItem> cartToPass = null;
                if (_currentUser != null && _currentUser.Role == 3)
                {
                    cartToPass = _cart;
                }

                var productWindow = new ProductWindow(productId, _currentUser, cartToPass);
                productWindow.Owner = this;
                productWindow.ShowDialog();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть карточку товара");
            }
        }

       

        private void CartBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var cartWindow = new CartWindow(_currentUser, _cart);
                cartWindow.Owner = this;

                if (cartWindow.ShowDialog() == true)
                {
                    _cart.Clear();
                    LoadData();
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть корзину");
            }
        }

        private void OrdersBtn_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                var ordersWindow = new OrdersWindow(_currentUser);
                ordersWindow.Owner = this;
                ordersWindow.ShowDialog();

                LoadData();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось открыть список заказов");
            }
        }

        private void LogoutBtn_Click(object sender, RoutedEventArgs e)
        {
            var loginWindow = new MainWindow();
            loginWindow.Show();
            Close();
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
        }

        private void SearchBox_TextChanged(object sender, TextChangedEventArgs e)
        {
            LoadProducts();
        }

        private void CategoryBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            LoadProducts();
        }

        private void SortBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            LoadProducts();
        }
    }
}

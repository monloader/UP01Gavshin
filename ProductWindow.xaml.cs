using Microsoft.EntityFrameworkCore;
using ShoeStore.Models;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Windows;
using System.Windows.Media.Imaging;

namespace ShoeStore
{
    public class SizeOption
    {
        public int Id { get; set; }
        public string Text { get; set; } = "";
    }
    public partial class ProductWindow : Window
    {
        private int _productId;
        private User? _currentUser;
        private List<CartItem>? _cart;
        private bool _orderMode;
        private List<Stock> _stocks = new List<Stock>();
        private decimal _finalPrice;

        public int SelectedSizeId { get; private set; }
        public int SelectedQuantity { get; private set; }
        public decimal SelectedPrice { get; private set; }

        public ProductWindow(int productId, User? currentUser, List<CartItem>? cart, bool orderMode = false)
        {
            InitializeComponent();

            _productId = productId;
            _currentUser = currentUser;
            _cart = cart;
            _orderMode = orderMode;

            if (_cart != null)
            {
                AddButton.Content = "Добавить в корзину";
            }
            else if (_orderMode)
            {
                AddButton.Content = "Добавить в заказ";
            }
            else
            {
                AddPanel.Visibility = Visibility.Collapsed;
            }

            LoadProduct();
        }

        private void LoadProduct()
        {
            try
            {
                using (var db = new DBContext())
                {
                    var product = db.Products
                        .Include(p => p.DeveloperNavigation)
                        .Include(p => p.SubcategoryNavigation)
                        .FirstOrDefault(p => p.Id == _productId);

                    if (product == null)
                    {
                        MessageBox.Show("Товар не найден");
                        Close();
                        return;
                    }

                    //получаем название категории
                    var category = db.Categories.FirstOrDefault(c => c.Id == product.SubcategoryNavigation.Category);
                    string categoryName = category != null ? category.Name : "";

                    //считаем скидку 25%
                    DateTime now = DateTime.Now;
                    DateTime firstDayCurrentMonth = new DateTime(now.Year, now.Month, 1);
                    DateTime firstDayPrevMonth = firstDayCurrentMonth.AddMonths(-1);

                    DateOnly startDate = DateOnly.FromDateTime(firstDayPrevMonth);
                    DateOnly endDate = DateOnly.FromDateTime(firstDayCurrentMonth);

                    bool orderedLastMonth = false;
                    var allOrderItems = db.Orderitems.Include(oi => oi.OrderNavigation).ToList();
                    foreach (var item in allOrderItems)
                    {
                        if (item.Product == _productId &&
                            item.OrderNavigation.Date >= startDate &&
                            item.OrderNavigation.Date < endDate)
                        {
                            orderedLastMonth = true;
                            break;
                        }
                    }

                    if (!orderedLastMonth)
                    {
                        _finalPrice = product.Price * 0.75m;
                    }
                    else
                    {
                        _finalPrice = product.Price;
                    }

                    NameText.Text = product.Product1;
                    CategoryText.Text = "Категория: " + categoryName + product.SubcategoryNavigation.Name;
                    DescriptionText.Text = product.Description;
                    CompoundText.Text = product.Compound;
                    DeveloperText.Text = product.DeveloperNavigation.Name;
                    PriceText.Text = _finalPrice.ToString("N2") + " руб.";

                    PhotoImage.Source = LoadImage(product.Image);

                    //загружаем размеры и остатки для товара
                    _stocks = db.Stocks
                        .Include(s => s.SizeNavigation)
                        .Where(s => s.Product == _productId)
                        .OrderBy(s => s.SizeNavigation.Size1)
                        .ToList();

                    string rangeText = "";
                    List<SizeOption> availableSizes = new List<SizeOption>();

                    foreach (var s in _stocks)
                    {
                        string sizeStr = s.SizeNavigation.Size1.ToString("0.#");

                        if (rangeText == "")
                        {
                            rangeText = sizeStr;
                        }
                        else
                        {
                            rangeText = rangeText + ", " + sizeStr;
                        }

                        if (s.QuantityAvailable > 0)
                        {
                            SizeOption opt = new SizeOption();
                            opt.Id = s.Size;
                            opt.Text = sizeStr ;
                            availableSizes.Add(opt);
                        }
                    }

                    if (rangeText == "")
                    {
                        SizeRangeText.Text = "Размеры не указаны";
                    }
                    else
                    {
                        SizeRangeText.Text = rangeText;
                    }

                    SizeBox.ItemsSource = availableSizes;

                    if (availableSizes.Count > 0)
                    {
                        SizeBox.SelectedIndex = 0;
                    }
                    else
                    {
                        AddButton.IsEnabled = false;
                        QuantityBox.IsEnabled = false;
                        MessageBox.Show("Этой модели сейчас нет в наличии");
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Не удалось загрузить товар");
            }
        }

        private static BitmapImage LoadImage(string? imageName)
        {
            string imagePath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", "picture.png");

            if (!string.IsNullOrWhiteSpace(imageName))
            {
                string candidate = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", imageName);
                if (File.Exists(candidate))
                {
                    imagePath = candidate;
                }
            }

            BitmapImage bitmap = new BitmapImage();
            bitmap.BeginInit();
            bitmap.UriSource = new Uri(imagePath);
            bitmap.EndInit();
            return bitmap;
        }

        private void AddBtn_Click(object sender, RoutedEventArgs e)
        {
            if (SizeBox.SelectedValue == null)
            {
                MessageBox.Show("Выберите размер");
                return;
            }

            int sizeId = (int)SizeBox.SelectedValue;

            Stock? stock = null;
            foreach (var s in _stocks)
            {
                if (s.Size == sizeId)
                {
                    stock = s;
                    break;
                }
            }

            if (stock == null)
            {
                MessageBox.Show("Нет данных об остатке для выбранного размера");
                return;
            }

            int quantity = 0;
            if (!int.TryParse(QuantityBox.Text, out quantity) || quantity <= 0)
            {
                MessageBox.Show("Введите целое число больше нуля");
                return;
            }

            if (quantity > stock.QuantityAvailable)
            {
                MessageBox.Show("Недостаточно товара. Доступно пар: " + stock.QuantityAvailable);
                return;
            }

            if (_cart != null)
            {
                AddToCart(sizeId, quantity, stock.QuantityAvailable);
            }
            else if (_orderMode)
            {
                SelectedSizeId = sizeId;
                SelectedQuantity = quantity;
                SelectedPrice = _finalPrice;
                DialogResult = true;
            }
        }

        private void AddToCart(int sizeId, int quantity, int availableQuantity)
        {
            foreach (var item in _cart!)
            {
                if (item.ProductId == _productId && item.SizeId == sizeId)
                {
                    int newQuantity = item.Quantity + quantity;

                    if (newQuantity > availableQuantity)
                    {
                        MessageBox.Show("В корзине уже " + item.Quantity + " пар. Доступно всего: " + availableQuantity);
                        return;
                    }

                    item.Quantity = newQuantity;
                    item.Price = _finalPrice;
                    MessageBox.Show("Товар добавлен в корзину");
                    Close();
                    return;
                }
            }

            CartItem newItem = new CartItem();
            newItem.ProductId = _productId;
            newItem.SizeId = sizeId;
            newItem.Quantity = quantity;
            newItem.Price = _finalPrice;

            _cart.Add(newItem);
            MessageBox.Show("Товар добавлен в корзину");
            Close();
        }

        private void BackBtn_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}

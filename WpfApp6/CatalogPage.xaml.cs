using System;
using System.Collections.Generic;
using System.Data.Entity;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;

namespace UP02.Podzhigaylo
{
    internal partial class CatalogPage : UserControl
    {
        private readonly MainWindow main;
        private readonly User user;
        private readonly bool canUseTools;
        private readonly bool isAdmin;
        private List<Product> products;

        internal CatalogPage(MainWindow main, User user)
        {
            InitializeComponent();
            this.main = main;
            this.user = user;
            canUseTools = user != null && user.RoleID >= Core.ManagerRole;
            isAdmin = user?.RoleID == Core.AdministratorRole;
            OrdersButton.Visibility = canUseTools ? Visibility.Visible : Visibility.Collapsed;
            CatalogTools.Visibility = OrdersButton.Visibility;
            AddProductButton.Visibility = isAdmin ? Visibility.Visible : Visibility.Collapsed;
            DiscountBox.ItemsSource = new[] { "Все диапазоны", "0–11,99 %", "12–18,99 %", "19 % и более" };
            SortBox.ItemsSource = new[]
            {
                "Без сортировки", "Остаток ↑", "Остаток ↓", "Цена ↑", "Цена ↓", "Скидка ↑", "Скидка ↓"
            };
            DiscountBox.SelectedIndex = 0;
            SortBox.SelectedIndex = 0;
            RefreshProducts();
        }

        internal void RefreshProducts()
        {
            using (var context = Core.Open())
            {
                products = context.Product.AsNoTracking().Include(p => p.Category).Include(p => p.Manufacturer)
                    .Include(p => p.Supplier).OrderBy(p => p.ID).ToList();
            }
            UpdateList();
        }

        private void SearchChanged(object sender, TextChangedEventArgs e) => UpdateList();

        private void SelectionChanged(object sender, SelectionChangedEventArgs e) => UpdateList();

        private void UpdateList()
        {
            if (products == null)
            {
                return;
            }

            IEnumerable<Product> result = products;
            if (canUseTools)
            {
                var words = SearchBox.Text.Split((char[])null, StringSplitOptions.RemoveEmptyEntries);
                result = result.Where(product => product.Matches(words));
                switch (DiscountBox.SelectedIndex)
                {
                    case 1:
                        result = result.Where(product => product.Discount < 12);
                        break;
                    case 2:
                        result = result.Where(product => product.Discount >= 12 && product.Discount < 19);
                        break;
                    case 3:
                        result = result.Where(product => product.Discount >= 19);
                        break;
                }
                switch (SortBox.SelectedIndex)
                {
                    case 1: result = result.OrderBy(p => p.Quantity); break;
                    case 2: result = result.OrderByDescending(p => p.Quantity); break;
                    case 3: result = result.OrderBy(p => p.Price); break;
                    case 4: result = result.OrderByDescending(p => p.Price); break;
                    case 5: result = result.OrderBy(p => p.Discount); break;
                    case 6: result = result.OrderByDescending(p => p.Discount); break;
                }
            }

            var items = result.ToList();
            ProductList.ItemsSource = items;
            ProductCount.Text = items.Count == 0 ? "Товары не найдены" : $"Показано товаров: {items.Count} из {products.Count}";
        }

        private void ShowOrders(object sender, RoutedEventArgs e)
        {
            if (canUseTools)
            {
                main.RunDatabaseAction(() => main.ShowOrders(this, user));
            }
        }

        private void LogOut(object sender, RoutedEventArgs e) => main.ShowLogin();

        private void AddProduct(object sender, RoutedEventArgs e) => OpenProduct(null);

        private void EditProduct(object sender, MouseButtonEventArgs e)
        {
            var item = ItemsControl.ContainerFromElement(ProductList, (DependencyObject)e.OriginalSource) as ListBoxItem;
            if (item?.DataContext is Product product)
            {
                OpenProduct(product.ID);
            }
        }

        private void EditProductWithEnter(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter && ProductList.SelectedItem is Product product)
            {
                e.Handled = true;
                OpenProduct(product.ID);
            }
        }

        private void OpenProduct(int? id)
        {
            if (!isAdmin)
            {
                return;
            }
            main.RunDatabaseAction(() =>
            {
                var window = new ProductWindow(id) { Owner = main };
                if (window.ShowDialog() == true)
                {
                    RefreshProducts();
                }
            });
        }
    }
}

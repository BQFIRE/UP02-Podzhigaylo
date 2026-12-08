using System;
using System.Globalization;
using System.Linq;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace UP02.Podzhigaylo
{
    public partial class Product
    {
        private static readonly Brush DiscountBrush = new SolidColorBrush(Color.FromRgb(72, 61, 139));
        private static readonly CultureInfo Russian = CultureInfo.GetCultureInfo("ru-RU");

        public decimal FinalPrice => Price - Price * Discount / 100m;
        public bool LargeDiscount => Discount > 15;
        public bool OutOfStock => Quantity == 0;
        public BitmapSource DisplayPhoto => PhotoFiles.Load(Photo);
        public string Heading => $"{Category.Name} | {Name}";
        public string Details => $"{Description}\nПроизводитель: {Manufacturer.Name}\nПоставщик: {Supplier.Name}"
            + $"\nЕдиница измерения: {UnitOfMeasurement}\nНа складе: {Quantity}";
        public string DiscountText => $"Скидка: {Discount}%";
        public string PriceText => Price.ToString("N2", Russian) + " ₽";
        public string FinalPriceText => Discount > 0 ? FinalPrice.ToString("N2", Russian) + " ₽" : "";
        public Brush PriceColor => Discount > 0 ? Brushes.Red : Brushes.Black;
        public TextDecorationCollection PriceDecoration => Discount > 0 ? TextDecorations.Strikethrough : null;
        public Brush RowColor => OutOfStock ? Brushes.LightGray : LargeDiscount ? DiscountBrush : Brushes.White;
        public Brush RowTextColor => LargeDiscount && !OutOfStock ? Brushes.White : Brushes.Black;

        internal bool Matches(string[] words)
        {
            var fields = new[]
            {
                Article, Name, Category.Name, Description, Manufacturer.Name, Supplier.Name, UnitOfMeasurement
            };
            return words.All(word => fields.Any(field =>
                field != null && field.IndexOf(word, StringComparison.CurrentCultureIgnoreCase) >= 0));
        }
    }

    public partial class Order
    {
        public string Details => $"Артикулы: {string.Join(", ", OrderProduct.Select(line => line.Product.Article))}"
            + $"\nСтатус: {Status.Name}\nПункт выдачи: {OrderPickUpPoint.Address}\nДата заказа: {OrderDate:dd.MM.yyyy}";
        public string PickupDateText => "Дата выдачи\n" + (DeliveryDate?.ToString("dd.MM.yyyy") ?? "Не назначена");
    }
}

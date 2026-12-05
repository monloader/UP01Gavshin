using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Product
{
    public int Id { get; set; }

    public int Subcategory { get; set; }

    public string Image { get; set; } = null!;

    public string Product1 { get; set; } = null!;

    public int Developer { get; set; }

    public string Description { get; set; } = null!;

    public string Compound { get; set; } = null!;

    public decimal Price { get; set; }

    public virtual Developer DeveloperNavigation { get; set; } = null!;

    public virtual ICollection<Orderitem> Orderitems { get; set; } = new List<Orderitem>();

    public virtual ICollection<Stock> Stocks { get; set; } = new List<Stock>();

    public virtual Subcategory SubcategoryNavigation { get; set; } = null!;
}

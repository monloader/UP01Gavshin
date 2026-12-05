using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Developer
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();

    public virtual ICollection<Stock> Stocks { get; set; } = new List<Stock>();
}

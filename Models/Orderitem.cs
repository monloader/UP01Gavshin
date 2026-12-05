using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Orderitem
{
    public int Id { get; set; }

    public int Order { get; set; }

    public int Product { get; set; }

    public int Size { get; set; }

    public int Quantity { get; set; }

    public decimal Price { get; set; }

    public virtual Order OrderNavigation { get; set; } = null!;

    public virtual Product ProductNavigation { get; set; } = null!;

    public virtual Size SizeNavigation { get; set; } = null!;
}

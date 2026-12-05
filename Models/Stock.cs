using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Stock
{
    public int Id { get; set; }

    public int Product { get; set; }

    public int Developer { get; set; }

    public int Size { get; set; }

    public int QuantityAvailable { get; set; }

    public virtual Developer DeveloperNavigation { get; set; } = null!;

    public virtual Product ProductNavigation { get; set; } = null!;

    public virtual Size SizeNavigation { get; set; } = null!;
}

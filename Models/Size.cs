using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Size
{
    public int Id { get; set; }

    public decimal Size1 { get; set; }

    public virtual ICollection<Orderitem> Orderitems { get; set; } = new List<Orderitem>();

    public virtual ICollection<Stock> Stocks { get; set; } = new List<Stock>();
}

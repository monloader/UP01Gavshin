using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class Order
{
    public int Id { get; set; }

    public int Number { get; set; }

    public DateOnly Date { get; set; }

    public int User { get; set; }

    public virtual ICollection<Orderitem> Orderitems { get; set; } = new List<Orderitem>();

    public virtual User UserNavigation { get; set; } = null!;
}

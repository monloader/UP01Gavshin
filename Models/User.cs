using System;
using System.Collections.Generic;

namespace ShoeStore.Models;

public partial class User
{
    public int Id { get; set; }

    public string Fio { get; set; } = null!;

    public string Login { get; set; } = null!;

    public int Role { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual Role RoleNavigation { get; set; } = null!;
}

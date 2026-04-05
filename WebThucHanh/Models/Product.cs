using System;
using System.Collections.Generic;

namespace WebThucHanh.Models;

public partial class Product
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public double UnitPrice { get; set; }

    public double? OldPrice { get; set; }

    public int? DiscountPercentage { get; set; }

    public string? Image { get; set; }

    public DateTime ProductDate { get; set; }

    public bool Available { get; set; }

    public string CategoryId { get; set; } = null!;

    public string? Description { get; set; }

    public virtual Category Category { get; set; } = null!;

    public virtual ICollection<OrderDetail> OrderDetails { get; set; } = new List<OrderDetail>();
}

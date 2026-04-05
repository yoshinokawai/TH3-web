using System;
using System.Collections.Generic;

namespace WebThucHanh.Models;

public partial class Category
{
    public string Id { get; set; } = null!;

    public string Name { get; set; } = null!;

    public string NameVn { get; set; } = null!;

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}

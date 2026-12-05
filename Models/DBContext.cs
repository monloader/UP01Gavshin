using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace ShoeStore.Models;

public partial class DBContext : DbContext
{
    public DBContext()
    {
    }

    public DBContext(DbContextOptions<DBContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Category> Categories { get; set; }

    public virtual DbSet<Developer> Developers { get; set; }

    public virtual DbSet<Order> Orders { get; set; }

    public virtual DbSet<Orderitem> Orderitems { get; set; }

    public virtual DbSet<Product> Products { get; set; }

    public virtual DbSet<Role> Roles { get; set; }

    public virtual DbSet<Size> Sizes { get; set; }

    public virtual DbSet<Stock> Stocks { get; set; }

    public virtual DbSet<Subcategory> Subcategories { get; set; }

    public virtual DbSet<User> Users { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
#warning To protect potentially sensitive information in your connection string, you should move it out of source code. You can avoid scaffolding the connection string by using the Name= syntax to read it from configuration - see https://go.microsoft.com/fwlink/?linkid=2131148. For more guidance on storing connection strings, see https://go.microsoft.com/fwlink/?LinkId=723263.
        => optionsBuilder.UseNpgsql("Host=localhost;Port=5432;Database=ShoeStore;Username=postgres;Password=postgres;SSL Mode=Disable");

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Category>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("categories_pkey");

            entity.ToTable("categories");

            entity.HasIndex(e => e.Name, "categories_name_key").IsUnique();

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(25)
                .HasColumnName("name");
        });

        modelBuilder.Entity<Developer>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("developers_pkey");

            entity.ToTable("developers");

            entity.HasIndex(e => e.Name, "developers_name_key").IsUnique();

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(50)
                .HasColumnName("name");
        });

        modelBuilder.Entity<Order>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("orders_pkey");

            entity.ToTable("orders");

            entity.HasIndex(e => e.Date, "orders_date_idx");

            entity.HasIndex(e => e.Number, "orders_number_key").IsUnique();

            entity.HasIndex(e => e.User, "orders_user_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Date).HasColumnName("date");
            entity.Property(e => e.Number).HasColumnName("number");
            entity.Property(e => e.User).HasColumnName("user");

            entity.HasOne(d => d.UserNavigation).WithMany(p => p.Orders)
                .HasForeignKey(d => d.User)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("orders_user_fkey");
        });

        modelBuilder.Entity<Orderitem>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("orderitems_pkey");

            entity.ToTable("orderitems");

            entity.HasIndex(e => e.Order, "orderitems_order_idx");

            entity.HasIndex(e => e.Product, "orderitems_product_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Order).HasColumnName("order");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.Product).HasColumnName("product");
            entity.Property(e => e.Quantity).HasColumnName("quantity");
            entity.Property(e => e.Size).HasColumnName("size");

            entity.HasOne(d => d.OrderNavigation).WithMany(p => p.Orderitems)
                .HasForeignKey(d => d.Order)
                .HasConstraintName("orderitems_order_fkey");

            entity.HasOne(d => d.ProductNavigation).WithMany(p => p.Orderitems)
                .HasForeignKey(d => d.Product)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("orderitems_product_fkey");

            entity.HasOne(d => d.SizeNavigation).WithMany(p => p.Orderitems)
                .HasForeignKey(d => d.Size)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("orderitems_size_fkey");
        });

        modelBuilder.Entity<Product>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("products_pkey");

            entity.ToTable("products");

            entity.HasIndex(e => e.Developer, "products_developer_idx");

            entity.HasIndex(e => e.Subcategory, "products_subcategory_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Compound)
                .HasColumnType("character varying")
                .HasColumnName("compound");
            entity.Property(e => e.Description)
                .HasColumnType("character varying")
                .HasColumnName("description");
            entity.Property(e => e.Developer).HasColumnName("developer");
            entity.Property(e => e.Image)
                .HasMaxLength(50)
                .HasColumnName("image");
            entity.Property(e => e.Price)
                .HasPrecision(10, 2)
                .HasColumnName("price");
            entity.Property(e => e.Product1)
                .HasMaxLength(150)
                .HasColumnName("product");
            entity.Property(e => e.Subcategory).HasColumnName("subcategory");

            entity.HasOne(d => d.DeveloperNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.Developer)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("products_developer_fkey");

            entity.HasOne(d => d.SubcategoryNavigation).WithMany(p => p.Products)
                .HasForeignKey(d => d.Subcategory)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("products_subcategory_fkey");
        });

        modelBuilder.Entity<Role>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("roles_pkey");

            entity.ToTable("roles");

            entity.HasIndex(e => e.Name, "roles_name_key").IsUnique();

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Name)
                .HasMaxLength(50)
                .HasColumnName("name");
        });

        modelBuilder.Entity<Size>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("sizes_pkey");

            entity.ToTable("sizes");

            entity.HasIndex(e => e.Size1, "sizes_size_key").IsUnique();

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Size1)
                .HasPrecision(4, 1)
                .HasColumnName("size");
        });

        modelBuilder.Entity<Stock>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("stocks_pkey");

            entity.ToTable("stocks");

            entity.HasIndex(e => e.Product, "stocks_product_idx");

            entity.HasIndex(e => new { e.Product, e.Size }, "stocks_product_size_key").IsUnique();

            entity.HasIndex(e => e.Size, "stocks_size_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Developer).HasColumnName("developer");
            entity.Property(e => e.Product).HasColumnName("product");
            entity.Property(e => e.QuantityAvailable).HasColumnName("quantity_available");
            entity.Property(e => e.Size).HasColumnName("size");

            entity.HasOne(d => d.DeveloperNavigation).WithMany(p => p.Stocks)
                .HasForeignKey(d => d.Developer)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("stocks_developer_fkey");

            entity.HasOne(d => d.ProductNavigation).WithMany(p => p.Stocks)
                .HasForeignKey(d => d.Product)
                .HasConstraintName("stocks_product_fkey");

            entity.HasOne(d => d.SizeNavigation).WithMany(p => p.Stocks)
                .HasForeignKey(d => d.Size)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("stocks_size_fkey");
        });

        modelBuilder.Entity<Subcategory>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("subcategories_pkey");

            entity.ToTable("subcategories");

            entity.HasIndex(e => e.Category, "subcategories_category_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Category).HasColumnName("category");
            entity.Property(e => e.Name)
                .HasMaxLength(50)
                .HasColumnName("name");

            entity.HasOne(d => d.CategoryNavigation).WithMany(p => p.Subcategories)
                .HasForeignKey(d => d.Category)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("subcategories_category_fkey");
        });

        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Id).HasName("users_pkey");

            entity.ToTable("users");

            entity.HasIndex(e => e.Login, "users_login_key").IsUnique();

            entity.HasIndex(e => e.Role, "users_role_idx");

            entity.Property(e => e.Id).HasColumnName("id");
            entity.Property(e => e.Fio)
                .HasMaxLength(100)
                .HasColumnName("fio");
            entity.Property(e => e.Login)
                .HasMaxLength(50)
                .HasColumnName("login");
            entity.Property(e => e.Role).HasColumnName("role");

            entity.HasOne(d => d.RoleNavigation).WithMany(p => p.Users)
                .HasForeignKey(d => d.Role)
                .OnDelete(DeleteBehavior.Restrict)
                .HasConstraintName("users_role_fkey");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}


using EFCoreDemo.Data.Models;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using Microsoft.EntityFrameworkCore;

namespace EFCoreDemo.Data.Configurations
{
    public class ProductConfiguration : IEntityTypeConfiguration<Product>
    {
        public void Configure(EntityTypeBuilder<Product> entity)
        {
            entity.ToTable("Products", "Catalog");

            entity.HasKey(p => p.Id);

            entity.Property(p => p.Id)
                  .ValueGeneratedOnAdd()
                  .UseIdentityColumn(seed: 1000, increment: 1);

            entity.Property(p => p.Name)
                  .IsRequired()
                  .HasMaxLength(200);

            entity.Property(p => p.Descritpion)
                  .IsRequired(false)
                  .HasColumnName("ProductDesc") //.HasColumnName("[DESC]")  // Square brackets escape reserved keywords
                  .HasColumnType("varchar(200)");

            entity.Property(p => p.MaxDiscount)
                  .IsRequired(false);


            entity.Property(p => p.Price)
                  .IsRequired()
                  .HasColumnType("decimal(18,2)");

            entity.HasOne(p => p.Category)
                  .WithMany(c => c.Products)
                  .HasForeignKey(p => p.CategoryId)
                  .OnDelete(DeleteBehavior.Cascade);

            // Seed
            entity.HasData(
                new Product { Id = 1, Name = "Laptop", Price = 75000, CategoryId = 1 },
                new Product { Id = 2, Name = "Mobile Phone", Price = 30000, CategoryId = 1 },
                new Product { Id = 3, Name = "Rice 5kg", Price = 450, CategoryId = 2 }
            );
        }
    }
}

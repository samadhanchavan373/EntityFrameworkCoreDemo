using EFCoreDemo.Data.Models;
using Microsoft.EntityFrameworkCore;
using System.Reflection;

namespace EFCoreDemo.Data.Data
{
    public class AppDbContext : DbContext
    {
        // Constructor required by EF Core
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options)
        {
        }

        // DbSets
        public DbSet<Product> Products { get; set; }
        public DbSet<Category> Categories { get; set; }

        // Fluent API configuration
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.ApplyConfigurationsFromAssembly(Assembly.GetAssembly(typeof(Product)));
        }
    }
}

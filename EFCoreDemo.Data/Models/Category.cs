namespace EFCoreDemo.Data.Models
{
    public class Category
    {
        public int Id { get; set; }        // PK
        public string Name { get; set; }   // Required

        // Navigation property
        public ICollection<Product> Products { get; set; }
    }
}

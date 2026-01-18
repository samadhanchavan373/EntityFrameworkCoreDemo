namespace EFCoreDemo.Data.Models
{
    public class Product
    {
        public int Id { get; set; }         // PK
        public string Name { get; set; }    // Required
        public decimal Price { get; set; }  // Required

        public string Descritpion { get; set; }

        public decimal? MaxDiscount { get; set; }

        public int CategoryId { get; set; } // FK

        // Navigation property
        public Category Category { get; set; }
    }
}

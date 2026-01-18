namespace EFCoreDemo.Controllers
{
    using EFCoreDemo.Data;
    using EFCoreDemo.Data.Data;
    using EFCoreDemo.Data.Models;
    using Microsoft.AspNetCore.Mvc;
    using Microsoft.EntityFrameworkCore;


        [ApiController]
        [Route("api/[controller]")]
        public class ProductsController : ControllerBase
        {
            private readonly AppDbContext _context;

            public ProductsController(AppDbContext context)
            {
                _context = context;
            }

            // GET: api/products
            [HttpGet]
            public async Task<ActionResult<IEnumerable<Product>>> GetAll()
            {
                var products = await _context.Products
                                             .Include(p => p.Category)
                                             .ToListAsync();
                return Ok(products);
            }

            // GET: api/products/5
            [HttpGet("{id:int}")]
            public async Task<ActionResult<Product>> GetById(int id)
            {
                var product = await _context.Products
                                            .Include(p => p.Category)
                                            .FirstOrDefaultAsync(p => p.Id == id);

                if (product == null)
                    return NotFound();

                return Ok(product);
            }

            // POST: api/products
            [HttpPost]
            public async Task<ActionResult<Product>> Create(Product product)
            {
                _context.Products.Add(product);
                await _context.SaveChangesAsync();

                return CreatedAtAction(nameof(GetById), new { id = product.Id }, product);
            }

            // PUT: api/products/5
            [HttpPut("{id:int}")]
            public async Task<IActionResult> Update(int id, Product product)
            {
                if (id != product.Id)
                    return BadRequest("ID mismatch");

                _context.Entry(product).State = EntityState.Modified;

                try
                {
                    await _context.SaveChangesAsync();
                }
                catch (DbUpdateConcurrencyException)
                {
                    var exists = await _context.Products.AnyAsync(p => p.Id == id);
                    if (!exists)
                        return NotFound();

                    throw;
                }

                return NoContent();
            }

            // DELETE: api/products/5
            [HttpDelete("{id:int}")]
            public async Task<IActionResult> Delete(int id)
            {
                var product = await _context.Products.FindAsync(id);
                if (product == null)
                    return NotFound();

                _context.Products.Remove(product);
                await _context.SaveChangesAsync();

                return NoContent();
            }
        }
}

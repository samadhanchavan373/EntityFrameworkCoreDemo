using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace EFCoreDemo.Migrations.MigrationsIgnore
{
    /// <inheritdoc />
    public partial class ProductDescription : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<string>(
                name: "ProductDesc",
                schema: "Catalog",
                table: "Products",
                type: "varchar(200)",
                nullable: true);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 1,
                column: "ProductDesc",
                value: null);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 2,
                column: "ProductDesc",
                value: null);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 3,
                column: "ProductDesc",
                value: null);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "ProductDesc",
                schema: "Catalog",
                table: "Products");
        }
    }
}

using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace EFCoreDemo.Migrations.MigrationsIgnore
{
    /// <inheritdoc />
    public partial class MaxDiscount : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<decimal>(
                name: "MaxDiscount",
                schema: "Catalog",
                table: "Products",
                type: "decimal(18,2)",
                nullable: true);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 1,
                column: "MaxDiscount",
                value: null);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 2,
                column: "MaxDiscount",
                value: null);

            migrationBuilder.UpdateData(
                schema: "Catalog",
                table: "Products",
                keyColumn: "Id",
                keyValue: 3,
                column: "MaxDiscount",
                value: null);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "MaxDiscount",
                schema: "Catalog",
                table: "Products");
        }
    }
}

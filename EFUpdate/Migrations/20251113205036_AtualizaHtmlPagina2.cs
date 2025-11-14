using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace EFUpdate.Migrations
{
    /// <inheritdoc />
    public partial class AtualizaHtmlPagina2 : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.UpdateData(
                table: "Paginas",
                keyColumn: "Id",
                keyValue: 1,
                column: "ConteudoHtml",
                value: """
                <!DOCTYPE html>
                <html lang='pt-BR'>
                <head>
                    <meta charset="UTF-8">
                    <title>Exemplo de Página HTML</title>
                    <style>
                        body { font-family: Arial; background-color: #f4f4f4; }
                        .card { background: #fff; padding: 20px; margin: 20px auto; width: 400px; border-radius: 8px; }
                    </style>
                </head>
                <body>
                    <div class='card'>
                        <h2>Título da Página</h2>
                        <p>Este é um exemplo de conteúdo HTML armazenado no banco.</p>
                    </div>
                </body>
                </html>
                """);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {

        }
    }
}

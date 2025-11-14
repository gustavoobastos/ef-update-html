using Microsoft.EntityFrameworkCore;

namespace EFUpdate
{

    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<Pagina> Paginas { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Pagina>(entity =>
            {
                entity.ToTable("Paginas");
                entity.HasKey(x => x.Id);

                entity.Property(x => x.ConteudoHtml)
                    .HasColumnType("nvarchar(max)");
            });
        }
    }
}

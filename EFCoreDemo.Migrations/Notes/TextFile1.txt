 1 dotnet ef migrations add MigrationProject --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 2 dotnet ef migrations add MigrationProjectNoChange --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 3. dotnet ef database update  MigrationProjectNoChange --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 //  dotnet ef database update --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 3  dotnet ef migrations script --idempotent  --project EFCoreDemo.Migrations  --startup-project EFCoreDemo -o Release1.sql
 
 
 // prod release 2 
 1   dotnet ef migrations add ProductDescription --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 2   dotnet ef migrations add MaxDiscount --project EFCoreDemo.Migrations  --startup-project EFCoreDemo
 3   dotnet ef migrations script 20251117211724_MigrationProjectNoChange 20251117221233_MaxDiscount --idempotent --project EFCoreDemo.Migrations  --startup
     -project EFCoreDemo -o Reslase2.sql
 4 
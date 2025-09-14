Create Table books(
book_id INT PRIMARY KEY IDENTITY,
title Nvarchar(200) NOT NULL, 
author Nvarchar(150) NOT NULL, 
genre Nvarchar(100), 
price decimal(8,2) not null check (price>0), 
stock INT not null check(stock>=0), 
published_year INT , 
added_at Date NOT NULL );

INSERT INTO books(title,author,genre,price,stock,published_year,added_at)
VALUES ('Kayýp Zamanýn Ýzinde','M. Proust','roman', 129.90, 25,1913,'2025-08-20'),
       ('Simyacý','P. Coelho','roman',89.50,40,1988,'2025-08-21'),
	   ('Sapiens', 'Y. N. Harari','tarih', 159.00, 18, 2011,'2025-08-25'), 
	   ('Ýnce Memed',' Y. Kemal','roman', 99.90, 12, 1955,'2025-08-22'),
	   ('Körlük',' J. Saramago',' roman', 119.00, 7, 1995,' 2025-08-28'),
	   ('Dune','F. Herbert','bilim', 149.00,30, 1965,'2025-09-01'),
	   ('Hayvan Çiftliði','G. Orwell','roman', 79.90, 55, 1945,' 2025-08-23'),
	   ('1984','G. Orwell','roman',99.00, 35, 1949,' 2025-08-24'),
	   ('Nutuk',' M. K. Atatürk','tarih', 139.00, 20, 1927,'2025-08-27'),
       ('Küçük Prens', 'A. de Saint-Exupéry', 'çocuk',69.90, 80,1943,'2025-08-26'), 
       ('Baþlangýç','D. Brown','roman',109.00, 22, 2017,' 2025-09-02'),
	   ('Atomik Alýþkanlýklar','J. Clear ', 'kiþisel geliþim', 129.00, 28 ,2018,' 2025-09-03'),
	   ('Zamanýn Kýsa Tarihi','S. Hawking','bilim',119.50, 16, 1988,'2025-08-29'),
	   ('Þeker Portakalý','J. M. de Vasconcelos',' roman', 84.90, 45, 1968,' 2025-08-30'),
	   ('Bir Ýdam Mahkûmunun Son Günü','V. Hugo',' roman', 74.90, 26, 1829,' 2025-08-31');

	   Select title, author,price from books order by price asc ; 
	   Select*from books where genre =N'roman' order by title asc;
	   Select*from books where price between 80 and 120 ;
	   Select title,stock from books where stock<20 ;
       Select*from  books where title like  N'%zaman%';
	   Select*from books where genre IN  (N'roman', N'bilim');
	   Select*from books where published_year >=2000 order by published_year DESC; 
	   Select*from books where added_at >= DATEADD(DAY, -10, '2025-09-10');
	   Select top 5* from books order by price DESC;
	   Select*from books where stock between 30 and 60 order by price ASC;
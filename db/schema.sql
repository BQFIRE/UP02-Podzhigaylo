-- Модуль 1. Вариант «Строительные материалы», исходные данные из Приложения 2.
-- Заказ № 7: 30.02.2025 заменено на 30.03.2025 по примеру UP02-Toys.
-- Выполните в SSMS целиком. Скрипт создаёт отдельную учебную базу.
-- Учётные записи и коды выдачи в поставке учебные.
USE [master];
GO
IF DB_ID(N'UP02_Podzhigaylo_Materials') IS NULL
    CREATE DATABASE [UP02_Podzhigaylo_Materials];
GO
USE [UP02_Podzhigaylo_Materials];
GO
SET NOCOUNT ON;
SET XACT_ABORT ON;
IF OBJECT_ID(N'dbo.Product', N'U') IS NOT NULL
    THROW 51000, N'База уже содержит каталог. Для повторного импорта используйте чистую базу.', 1;
BEGIN TRY
BEGIN TRANSACTION;
CREATE TABLE [dbo].[Category](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](250) NOT NULL,
 CONSTRAINT [PK_Category] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[Manufacturer](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](250) NOT NULL,
 CONSTRAINT [PK_Manufacturer] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[Order](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[OrderDate] [date] NOT NULL,
	[DeliveryDate] [date] NULL,
	[OrderPickupPointID] [int] NOT NULL,
	[ClientID] [int] NOT NULL,
	[PickUpCode] [nvarchar](50) NOT NULL,
	[StatusID] [int] NOT NULL,
 CONSTRAINT [PK_Order] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[OrderPickUpPoint](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Address] [nvarchar](max) NOT NULL,
 CONSTRAINT [PK_OrderPickUpPoint] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
CREATE TABLE [dbo].[OrderProduct](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[OrderID] [int] NOT NULL,
	[ProductID] [int] NOT NULL,
	[ProductCount] [int] NOT NULL,
 CONSTRAINT [PK_OrderProduct] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[Product](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Article] [nvarchar](20) NOT NULL,
	[Name] [nvarchar](250) NOT NULL,
	[UnitOfMeasurement] [nvarchar](5) NOT NULL,
	[Price] [decimal](18, 2) NOT NULL,
	[SupplierID] [int] NOT NULL,
	[ManufacturerID] [int] NOT NULL,
	[CategoryID] [int] NOT NULL,
	[Discount] [int] NOT NULL,
	[Quantity] [int] NOT NULL,
	[Description] [nvarchar](max) NOT NULL,
	[Photo] [nvarchar](150) NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
CREATE TABLE [dbo].[Role](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Role] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[Status](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_Status] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[Supplier](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](250) NOT NULL,
 CONSTRAINT [PK_Supplier] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
CREATE TABLE [dbo].[User](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[RoleID] [int] NOT NULL,
	[Name] [nvarchar](250) NOT NULL,
	[Login] [nvarchar](250) NOT NULL,
	[Password] [nvarchar](150) NOT NULL,
 CONSTRAINT [PK_User] PRIMARY KEY CLUSTERED
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
SET IDENTITY_INSERT dbo.[Category] ON;
INSERT dbo.[Category] ([ID],[Name]) VALUES (1, N'Общестроительные материалы');
INSERT dbo.[Category] ([ID],[Name]) VALUES (2, N'Стеновые и фасадные материалы');
INSERT dbo.[Category] ([ID],[Name]) VALUES (3, N'Сухие строительные смеси и гидроизоляция');
INSERT dbo.[Category] ([ID],[Name]) VALUES (4, N'Ручной инструмент');
INSERT dbo.[Category] ([ID],[Name]) VALUES (5, N'Защита лица, глаз, головы');
SET IDENTITY_INSERT dbo.[Category] OFF;

SET IDENTITY_INSERT dbo.[Manufacturer] ON;
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (1, N'М500');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (2, N'Изостронг');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (3, N'Knauf');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (4, N'MixMaster');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (5, N'ЛСР');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (6, N'ВОЛМА');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (7, N'Vinylon');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (8, N'Павловский завод');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (9, N'Weber');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (10, N'Hesler');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (11, N'Armero');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (12, N'Wenzo Roma');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (13, N'KILIMGRIN');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (14, N'Исток');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (15, N'RUIZ');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (16, N'Husqvarna');
INSERT dbo.[Manufacturer] ([ID],[Name]) VALUES (17, N'Delta');
SET IDENTITY_INSERT dbo.[Manufacturer] OFF;

SET IDENTITY_INSERT dbo.[Supplier] ON;
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (1, N'М500');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (2, N'Изостронг');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (3, N'Knauf');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (4, N'MixMaster');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (5, N'ЛСР');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (6, N'ВОЛМА');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (7, N'Vinylon');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (8, N'Павловский завод');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (9, N'Weber');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (10, N'Hesler');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (11, N'Armero');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (12, N'Wenzo Roma');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (13, N'KILIMGRIN');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (14, N'Исток');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (15, N'RUIZ');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (16, N'Husqvarna');
INSERT dbo.[Supplier] ([ID],[Name]) VALUES (17, N'Delta');
SET IDENTITY_INSERT dbo.[Supplier] OFF;

SET IDENTITY_INSERT dbo.[Role] ON;
INSERT dbo.[Role] ([ID],[Name]) VALUES (1, N'Гость');
INSERT dbo.[Role] ([ID],[Name]) VALUES (2, N'Авторизованный клиент');
INSERT dbo.[Role] ([ID],[Name]) VALUES (3, N'Менеджер');
INSERT dbo.[Role] ([ID],[Name]) VALUES (4, N'Администратор');
SET IDENTITY_INSERT dbo.[Role] OFF;

SET IDENTITY_INSERT dbo.[Status] ON;
INSERT dbo.[Status] ([ID],[Name]) VALUES (1, N'Новый');
INSERT dbo.[Status] ([ID],[Name]) VALUES (2, N'Завершен');
SET IDENTITY_INSERT dbo.[Status] OFF;

SET IDENTITY_INSERT dbo.[OrderPickUpPoint] ON;
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (1, N'420151, г. Лесной, ул. Вишневая, 32');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (2, N'125061, г. Лесной, ул. Подгорная, 8');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (3, N'630370, г. Лесной, ул. Шоссейная, 24');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (4, N'400562, г. Лесной, ул. Зеленая, 32');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (5, N'614510, г. Лесной, ул. Маяковского, 47');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (6, N'410542, г. Лесной, ул. Светлая, 46');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (7, N'620839, г. Лесной, ул. Цветочная, 8');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (8, N'443890, г. Лесной, ул. Коммунистическая, 1');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (9, N'603379, г. Лесной, ул. Спортивная, 46');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (10, N'603721, г. Лесной, ул. Гоголя, 41');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (11, N'410172, г. Лесной, ул. Северная, 13');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (12, N'614611, г. Лесной, ул. Молодежная, 50');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (13, N'454311, г.Лесной, ул. Новая, 19');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (14, N'660007, г.Лесной, ул. Октябрьская, 19');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (15, N'603036, г. Лесной, ул. Садовая, 4');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (16, N'394060, г.Лесной, ул. Фрунзе, 43');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (17, N'410661, г. Лесной, ул. Школьная, 50');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (18, N'625590, г. Лесной, ул. Коммунистическая, 20');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (19, N'625683, г. Лесной, ул. 8 Марта');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (20, N'450983, г.Лесной, ул. Комсомольская, 26');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (21, N'394782, г. Лесной, ул. Чехова, 3');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (22, N'603002, г. Лесной, ул. Дзержинского, 28');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (23, N'450558, г. Лесной, ул. Набережная, 30');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (24, N'344288, г. Лесной, ул. Чехова, 1');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (25, N'614164, г.Лесной,  ул. Степная, 30');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (26, N'394242, г. Лесной, ул. Коммунистическая, 43');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (27, N'660540, г. Лесной, ул. Солнечная, 25');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (28, N'125837, г. Лесной, ул. Шоссейная, 40');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (29, N'125703, г. Лесной, ул. Партизанская, 49');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (30, N'625283, г. Лесной, ул. Победы, 46');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (31, N'614753, г. Лесной, ул. Полевая, 35');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (32, N'426030, г. Лесной, ул. Маяковского, 44');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (33, N'450375, г. Лесной ул. Клубная, 44');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (34, N'625560, г. Лесной, ул. Некрасова, 12');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (35, N'630201, г. Лесной, ул. Комсомольская, 17');
INSERT dbo.[OrderPickUpPoint] ([ID],[Address]) VALUES (36, N'190949, г. Лесной, ул. Мичурина, 26');
SET IDENTITY_INSERT dbo.[OrderPickUpPoint] OFF;

SET IDENTITY_INSERT dbo.[User] ON;
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (1, 4, N'Администратор 1', N'admin1', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (2, 4, N'Администратор 2', N'admin2', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (3, 4, N'Администратор 3', N'admin3', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (4, 3, N'Менеджер 4', N'manager4', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (5, 3, N'Менеджер 5', N'manager5', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (6, 3, N'Менеджер 6', N'manager6', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (7, 2, N'Клиент 7', N'client7', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (8, 2, N'Клиент 8', N'client8', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (9, 2, N'Клиент 9', N'client9', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
INSERT dbo.[User] ([ID],[RoleID],[Name],[Login],[Password]) VALUES (10, 2, N'Клиент 10', N'client10', N'1cc18eb1a5dc05303569b4d7f0126d3c7d7d4a6e4eb7e0d26075d8bca7ee8eb8');
SET IDENTITY_INSERT dbo.[User] OFF;

SET IDENTITY_INSERT dbo.[Product] ON;
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (1, N'PMEZMH', N'Цемент', N'шт.', 440.00, 1, 1, 1, 8, 34, N'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', N'images/pmezmh.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (2, N'BPV4MM', N'Пленка техническая', N'шт.', 8.00, 2, 2, 1, 8, 2, N'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', N'images/bpv4mm.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (3, N'JVL42J', N'Пленка техническая', N'шт.', 13.00, 2, 2, 1, 4, 34, N'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', N'images/jvl42j.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (4, N'F895RB', N'Песок строительный', N'шт.', 102.00, 3, 3, 1, 6, 7, N'Песок строительный 50 кг', N'images/f895rb.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (5, N'3XBOTN', N'Керамзит фракция', N'шт.', 110.00, 4, 4, 1, 5, 21, N'Керамзит фракция 10-20 мм 0,05 куб.м', N'images/3xbotn.jpeg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (6, N'3L7RCZ', N'Газобетон', N'шт.', 7400.00, 5, 5, 2, 2, 20, N'Газобетон ЛСР 100х250х625 мм D400', N'images/3l7rcz.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (7, N'S72AM3', N'Пазогребневая плита', N'шт.', 500.00, 6, 6, 2, 5, 35, N'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', N'images/s72am3.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (8, N'2G3280', N'Угол наружный', N'шт.', 795.00, 7, 7, 2, 9, 20, N'Угол наружный Vinylon 3050 мм серо-голубой', N'images/2g3280.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (9, N'MIO8YV', N'Кирпич', N'шт.', 30.00, 6, 6, 2, 9, 31, N'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', N'images/mio8yv.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (10, N'UER2QD', N'Скоба для пазогребневой плиты', N'шт.', 25.00, 3, 3, 2, 8, 27, N'Скоба для пазогребневой плиты Knauf С1 120х100 мм', N'images/uer2qd.jpg');
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (11, N'ZR70B4', N'Кирпич', N'шт.', 16.00, 8, 8, 2, 3, 0, N'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (12, N'LPDDM4', N'Штукатурка гипсовая', N'шт.', 500.00, 3, 3, 3, 6, 38, N'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (13, N'LQ48MW', N'Штукатурка гипсовая', N'шт.', 462.00, 9, 9, 3, 6, 33, N'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (14, N'O43COU', N'Шпаклевка', N'шт.', 750.00, 6, 6, 3, 1, 16, N'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (15, N'M26EXW', N'Клей для плитки, керамогранита и камня', N'шт.', 340.00, 3, 3, 3, 8, 0, N'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (16, N'K0YACK', N'Смесь цементно-песчаная', N'шт.', 160.00, 4, 4, 3, 8, 19, N'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (17, N'ASPXSG', N'Ровнитель', N'шт.', 711.00, 9, 9, 3, 10, 20, N'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (18, N'ZKQ5FF', N'Лезвие для ножа', N'шт.', 65.00, 10, 10, 4, 6, 6, N'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (19, N'4WZEOT', N'Лезвие для ножа', N'шт.', 110.00, 11, 11, 4, 6, 17, N'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (20, N'4JR1HN', N'Шпатель', N'шт.', 26.00, 10, 10, 4, 6, 7, N'Шпатель малярный 100 мм с пластиковой ручкой', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (21, N'Z3XFSP', N'Нож строительный', N'шт.', 63.00, 10, 10, 4, 8, 5, N'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (22, N'I6MH89', N'Валик', N'шт.', 326.00, 12, 12, 4, 12, 3, N'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (23, N'83M5ME', N'Кисть', N'шт.', 122.00, 11, 11, 4, 9, 26, N'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (24, N'61PGH3', N'Очки защитные', N'шт.', 184.00, 13, 13, 5, 6, 25, N'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (25, N'GN6ICZ', N'Каска защитная', N'шт.', 154.00, 14, 14, 5, 15, 8, N'Каска защитная Исток (КАС001О) оранжевая', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (26, N'Z3LO0U', N'Очки защитные', N'шт.', 228.00, 15, 15, 5, 9, 11, N'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (27, N'QHNOKR', N'Маска защитная', N'шт.', 251.00, 14, 14, 5, 2, 22, N'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (28, N'EQ6RKO', N'Подшлемник', N'шт.', 36.00, 16, 16, 5, 17, 22, N'Подшлемник для каски одноразовый', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (29, N'81F1WG', N'Каска защитная', N'шт.', 1500.00, 17, 17, 5, 2, 13, N'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL);
INSERT dbo.[Product] ([ID],[Article],[Name],[UnitOfMeasurement],[Price],[SupplierID],[ManufacturerID],[CategoryID],[Discount],[Quantity],[Description],[Photo]) VALUES (30, N'0YGHZ7', N'Очки защитные', N'шт.', 700.00, 16, 16, 5, 9, 36, N'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);
SET IDENTITY_INSERT dbo.[Product] OFF;

SET IDENTITY_INSERT dbo.[Order] ON;
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (1, CONVERT(date,'20250227',112), CONVERT(date,'20250420',112), 1, 7, N'801', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (2, CONVERT(date,'20240928',112), CONVERT(date,'20250421',112), 11, 8, N'802', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (3, CONVERT(date,'20250321',112), CONVERT(date,'20250422',112), 2, 9, N'803', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (4, CONVERT(date,'20250220',112), CONVERT(date,'20250423',112), 11, 10, N'804', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (5, CONVERT(date,'20250317',112), CONVERT(date,'20250424',112), 2, 7, N'805', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (6, CONVERT(date,'20250301',112), CONVERT(date,'20250425',112), 15, 8, N'806', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (7, CONVERT(date,'20250330',112), CONVERT(date,'20250426',112), 3, 9, N'807', 2);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (8, CONVERT(date,'20250331',112), CONVERT(date,'20250427',112), 19, 10, N'808', 1);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (9, CONVERT(date,'20250402',112), CONVERT(date,'20250428',112), 5, 9, N'809', 1);
INSERT dbo.[Order] ([ID],[OrderDate],[DeliveryDate],[OrderPickupPointID],[ClientID],[PickUpCode],[StatusID]) VALUES (10, CONVERT(date,'20250403',112), CONVERT(date,'20250429',112), 19, 10, N'810', 1);
SET IDENTITY_INSERT dbo.[Order] OFF;

SET IDENTITY_INSERT dbo.[OrderProduct] ON;
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (1, 1, 1, 2);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (2, 1, 2, 2);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (3, 2, 3, 1);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (4, 2, 4, 1);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (5, 3, 5, 10);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (6, 3, 6, 10);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (7, 4, 7, 5);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (8, 4, 8, 4);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (9, 5, 9, 2);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (10, 5, 10, 2);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (11, 6, 11, 1);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (12, 6, 12, 1);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (13, 7, 13, 10);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (14, 7, 14, 10);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (15, 8, 15, 5);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (16, 8, 16, 4);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (17, 9, 17, 5);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (18, 9, 18, 1);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (19, 10, 19, 5);
INSERT dbo.[OrderProduct] ([ID],[OrderID],[ProductID],[ProductCount]) VALUES (20, 10, 20, 5);
SET IDENTITY_INSERT dbo.[OrderProduct] OFF;

ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_OrderPickUpPoint] FOREIGN KEY([OrderPickupPointID])
REFERENCES [dbo].[OrderPickUpPoint] ([ID])
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_OrderPickUpPoint]
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_Status] FOREIGN KEY([StatusID])
REFERENCES [dbo].[Status] ([ID])
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_Status]
ALTER TABLE [dbo].[Order]  WITH CHECK ADD  CONSTRAINT [FK_Order_User] FOREIGN KEY([ClientID])
REFERENCES [dbo].[User] ([ID])
ALTER TABLE [dbo].[Order] CHECK CONSTRAINT [FK_Order_User]
ALTER TABLE [dbo].[OrderProduct]  WITH CHECK ADD  CONSTRAINT [FK_OrderProduct_Order] FOREIGN KEY([OrderID])
REFERENCES [dbo].[Order] ([ID])
ALTER TABLE [dbo].[OrderProduct] CHECK CONSTRAINT [FK_OrderProduct_Order]
ALTER TABLE [dbo].[OrderProduct]  WITH CHECK ADD  CONSTRAINT [FK_OrderProduct_Product] FOREIGN KEY([ProductID])
REFERENCES [dbo].[Product] ([ID])
ALTER TABLE [dbo].[OrderProduct] CHECK CONSTRAINT [FK_OrderProduct_Product]
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Category] FOREIGN KEY([CategoryID])
REFERENCES [dbo].[Category] ([ID])
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Category]
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Manufacturer] FOREIGN KEY([ManufacturerID])
REFERENCES [dbo].[Manufacturer] ([ID])
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Manufacturer]
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Supplier] FOREIGN KEY([SupplierID])
REFERENCES [dbo].[Supplier] ([ID])
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Supplier]
ALTER TABLE [dbo].[User]  WITH CHECK ADD  CONSTRAINT [FK_User_Role] FOREIGN KEY([RoleID])
REFERENCES [dbo].[Role] ([ID])
ALTER TABLE [dbo].[User] CHECK CONSTRAINT [FK_User_Role]

ALTER TABLE dbo.Product ADD CONSTRAINT CK_Product_Values CHECK (Price >= 0 AND Quantity >= 0 AND Discount BETWEEN 0 AND 100);
ALTER TABLE dbo.OrderProduct ADD CONSTRAINT CK_OrderProduct_Count CHECK (ProductCount > 0);
ALTER TABLE dbo.OrderProduct ADD CONSTRAINT UQ_OrderProduct_Order_Product UNIQUE (OrderID, ProductID);
ALTER TABLE dbo.Product ADD CONSTRAINT UQ_Product_Article UNIQUE (Article);
ALTER TABLE dbo.[User] ADD CONSTRAINT UQ_User_Login UNIQUE (Login);

ALTER TABLE dbo.Supplier ADD CONSTRAINT UQ_Supplier_Name UNIQUE ([Name]);
ALTER TABLE dbo.Manufacturer ADD CONSTRAINT UQ_Manufacturer_Name UNIQUE ([Name]);
ALTER TABLE dbo.Category ADD CONSTRAINT UQ_Category_Name UNIQUE ([Name]);
ALTER TABLE dbo.Status ADD CONSTRAINT UQ_Status_Name UNIQUE ([Name]);
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO

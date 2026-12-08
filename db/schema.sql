-- Выполните в SSMS целиком. Скрипт создаёт отдельную учебную базу.
-- Учётные записи и коды выдачи в поставке учебные.
USE [master];
GO
IF DB_ID(N'UP02_Podzhigaylo') IS NULL
    CREATE DATABASE [UP02_Podzhigaylo];
GO
USE [UP02_Podzhigaylo];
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
SET IDENTITY_INSERT [dbo].[Category] ON 

INSERT [dbo].[Category] ([ID], [Name]) VALUES (1, N'Велосипед взрослый горный')
INSERT [dbo].[Category] ([ID], [Name]) VALUES (2, N'Велосипед городской подростковый')
INSERT [dbo].[Category] ([ID], [Name]) VALUES (3, N'Велосипед городской взрослый')
INSERT [dbo].[Category] ([ID], [Name]) VALUES (4, N'Велосипед детский горный')
INSERT [dbo].[Category] ([ID], [Name]) VALUES (5, N'Велосипед детский городской')
SET IDENTITY_INSERT [dbo].[Category] OFF
SET IDENTITY_INSERT [dbo].[Manufacturer] ON 

INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (1, N'Slash')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (2, N'Shimano')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (3, N'Skill bike')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (4, N'NEXT')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (5, N'Aero')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (6, N'Fizard')
INSERT [dbo].[Manufacturer] ([ID], [Name]) VALUES (7, N'kari')
SET IDENTITY_INSERT [dbo].[Manufacturer] OFF
SET IDENTITY_INSERT [dbo].[Order] ON 

INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (1, CAST(N'2023-02-27' AS Date), CAST(N'2023-04-20' AS Date), 1, 10, N'601', 1)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (2, CAST(N'2022-09-28' AS Date), CAST(N'2023-04-21' AS Date), 11, 1, N'602', 1)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (3, CAST(N'2023-03-21' AS Date), CAST(N'2023-04-22' AS Date), 2, 2, N'603', 1)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (4, CAST(N'2023-02-20' AS Date), CAST(N'2023-04-23' AS Date), 11, 3, N'604', 2)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (5, CAST(N'2023-03-17' AS Date), CAST(N'2023-04-24' AS Date), 2, 10, N'605', 2)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (6, CAST(N'2023-03-01' AS Date), CAST(N'2023-04-25' AS Date), 15, 1, N'606', 2)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (7, CAST(N'2023-03-30' AS Date), CAST(N'2023-04-26' AS Date), 3, 2, N'607', 2)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (8, CAST(N'2023-03-31' AS Date), CAST(N'2023-04-27' AS Date), 19, 3, N'608', 1)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (9, CAST(N'2023-04-02' AS Date), CAST(N'2023-04-28' AS Date), 5, 10, N'609', 1)
INSERT [dbo].[Order] ([ID], [OrderDate], [DeliveryDate], [OrderPickupPointID], [ClientID], [PickUpCode], [StatusID]) VALUES (10, CAST(N'2023-04-03' AS Date), CAST(N'2023-04-29' AS Date), 19, 10, N'610', 1)
SET IDENTITY_INSERT [dbo].[Order] OFF
SET IDENTITY_INSERT [dbo].[OrderPickUpPoint] ON 

INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (1, N'420151, г. Лесной, ул. Вишневая, 32')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (2, N'125061, г. Лесной, ул. Подгорная, 8')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (3, N'630370, г. Лесной, ул. Шоссейная, 24')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (4, N'400562, г. Лесной, ул. Зеленая, 32')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (5, N'614510, г. Лесной, ул. Маяковского, 47')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (6, N'410542, г. Лесной, ул. Светлая, 46')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (7, N'620839, г. Лесной, ул. Цветочная, 8')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (8, N'443890, г. Лесной, ул. Коммунистическая, 1')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (9, N'603379, г. Лесной, ул. Спортивная, 46')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (10, N'603721, г. Лесной, ул. Гоголя, 41')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (11, N'410172, г. Лесной, ул. Северная, 13')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (12, N'614611, г. Лесной, ул. Молодежная, 50')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (13, N'454311, г.Лесной, ул. Новая, 19')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (14, N'660007, г.Лесной, ул. Октябрьская, 19')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (15, N'603036, г. Лесной, ул. Садовая, 4')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (16, N'394060, г.Лесной, ул. Фрунзе, 43')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (17, N'410661, г. Лесной, ул. Школьная, 50')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (18, N'625590, г. Лесной, ул. Коммунистическая, 20')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (19, N'625683, г. Лесной, ул. 8 Марта')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (20, N'450983, г.Лесной, ул. Комсомольская, 26')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (21, N'394782, г. Лесной, ул. Чехова, 3')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (22, N'603002, г. Лесной, ул. Дзержинского, 28')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (23, N'450558, г. Лесной, ул. Набережная, 30')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (24, N'344288, г. Лесной, ул. Чехова, 1')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (25, N'614164, г.Лесной,  ул. Степная, 30')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (26, N'394242, г. Лесной, ул. Коммунистическая, 43')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (27, N'660540, г. Лесной, ул. Солнечная, 25')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (28, N'125837, г. Лесной, ул. Шоссейная, 40')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (29, N'125703, г. Лесной, ул. Партизанская, 49')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (30, N'625283, г. Лесной, ул. Победы, 46')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (31, N'614753, г. Лесной, ул. Полевая, 35')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (32, N'426030, г. Лесной, ул. Маяковского, 44')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (33, N'450375, г. Лесной ул. Клубная, 44')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (34, N'625560, г. Лесной, ул. Некрасова, 12')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (35, N'630201, г. Лесной, ул. Комсомольская, 17')
INSERT [dbo].[OrderPickUpPoint] ([ID], [Address]) VALUES (36, N'190949, г. Лесной, ул. Мичурина, 26')
SET IDENTITY_INSERT [dbo].[OrderPickUpPoint] OFF
SET IDENTITY_INSERT [dbo].[OrderProduct] ON 

INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (41, 1, 1, 2)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (42, 1, 2, 2)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (43, 2, 2, 1)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (44, 2, 1, 1)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (45, 3, 3, 10)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (46, 3, 4, 10)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (47, 4, 5, 5)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (48, 4, 3, 4)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (49, 5, 6, 20)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (50, 5, 7, 20)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (51, 6, 1, 2)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (52, 6, 2, 2)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (53, 7, 8, 3)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (54, 7, 9, 3)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (55, 8, 5, 1)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (56, 8, 6, 1)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (57, 9, 10, 5)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (58, 9, 9, 1)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (59, 10, 9, 5)
INSERT [dbo].[OrderProduct] ([ID], [OrderID], [ProductID], [ProductCount]) VALUES (60, 10, 10, 5)
SET IDENTITY_INSERT [dbo].[OrderProduct] OFF
SET IDENTITY_INSERT [dbo].[Product] ON 

INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (1, N'А112Т4', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 17" Черный (162-172 см)', N'шт.', CAST(19775.00 AS Decimal(18, 2)), 1, 1, 1, 30, 15, N'Горный велосипед Slash Stream 27.5 (2025) – легкий и надежный компаньон для поездок по пересеченной местности. Мощные шатуны интенсивно передают усилия мышц на вал каретки.', N'images/1.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (2, N'G843H5', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 19" Синий (172-182 см)', N'шт.', CAST(19791.00 AS Decimal(18, 2)), 1, 1, 1, 30, 9, N'В комплектацию включены дисковые механические тормоза RPT DSC-310. Особый упор разработчики рамы данной модели сделали на увеличение прочности мест наибольшей нагрузки.', N'images/2.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (3, N'D325D4', N'Велосипед городской подростковый серый', N'шт.', CAST(9919.00 AS Decimal(18, 2)), 2, 2, 2, 5, 12, N'Городской подростковый велосипед - идеальный выбор для активного образа жизни!
Откройте для себя комфорт и свободу передвижения с нашим стильным городским велосипедом.', N'images/3.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (4, N'S432T5', N'Велосипед Skill Bike 3051, городской, 21 скорость, сталь, 29" колеса, черно-красный', N'шт.', CAST(16442.00 AS Decimal(18, 2)), 3, 3, 3, 15, 15, N'SKILL BIKE модель 3051 - горный велосипед на спицах, обеспечивающий уверенную и комфортную езду как по городским улицам, так и по горной местности.', N'images/4.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (5, N'F325D4', N'Велосипед Skillbike 3052, горный, складной, рама 17 дюймов, колеса 26 дюймов, 21 скорость', N'шт.', CAST(17985.00 AS Decimal(18, 2)), 3, 3, 1, 18, 50, N'SKILL BIKE модель 3052 - велосипед складной, предназначен для тех, кто ценит комфорт, стиль и максимальную мобильность. Горный велосипед легко помещается в багажник и идеально подходит для активных поездок в городской суете.', N'images/5.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (6, N'G432G6', N'Велосипед Skill Bike 3053, горный, двухподвесный, рама 17 дюймов, колеса 26 дюймов, 21 скорость', N'шт.', CAST(17621.00 AS Decimal(18, 2)), 3, 3, 1, 20, 0, N'SKILL BIKE модель 3053 - горный велосипед на литых дисках, имеет амортизаторы как на переднем, так и на заднем колесе.', N'images/6.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (7, N'H542F5', N'Велосипед MILANO M300, горный, для взрослых, 26", 7 скоростей', N'шт.', CAST(13509.00 AS Decimal(18, 2)), 4, 4, 1, 4, 5, N'Горный велосипед MILANO M300 с диаметром колес 26 дюйма подойдет для подростков и взрослых, без усилий позволит преодолевать любые непроходимые каменистые поверхности и зоны бездорожья.', N'images/7.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (8, N'C346F5', N'Горный велосипед скоростной, колёса 24", рама - 14", черно-красный', N'шт.', CAST(15212.00 AS Decimal(18, 2)), 4, 5, 4, 5, 4, N'Горный велосипед – это надежный и стильный выбор для любителей активного отдыха. Удобное седло из искусственной кожи и наличие подножки добавляют удобства во время поездок.', N'images/8.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (9, N'F256G6', N'26" Велосипед Fizard, 15" алюминий, дисковые тормоза, 21 скорость, серый', N'шт.', CAST(15126.00 AS Decimal(18, 2)), 4, 6, 4, 25, 3, N'Горный велосипед Fizard — надёжный универсальный маунтинбайк для города и бездорожья.', N'images/9.jpg')
INSERT [dbo].[Product] ([ID], [Article], [Name], [UnitOfMeasurement], [Price], [SupplierID], [ManufacturerID], [CategoryID], [Discount], [Quantity], [Description], [Photo]) VALUES (10, N'J532V5', N'Велосипед двухколесный детский 14 дюймов, со светящимися колесами, черный', N'шт.', CAST(6417.00 AS Decimal(18, 2)), 5, 7, 5, 8, 6, N'Велосипед двухколесный детский 14 дюймов от Kari - это надежный и безопасный транспорт для вашего ребенка.', NULL)
SET IDENTITY_INSERT [dbo].[Product] OFF
SET IDENTITY_INSERT [dbo].[Role] ON 

INSERT [dbo].[Role] ([ID], [Name]) VALUES (1, N'Гость')
INSERT [dbo].[Role] ([ID], [Name]) VALUES (2, N'Авторизованный клиент')
INSERT [dbo].[Role] ([ID], [Name]) VALUES (3, N'Менеджер')
INSERT [dbo].[Role] ([ID], [Name]) VALUES (4, N'Администратор')
SET IDENTITY_INSERT [dbo].[Role] OFF
SET IDENTITY_INSERT [dbo].[Status] ON 

INSERT [dbo].[Status] ([ID], [Name]) VALUES (1, N'Новый')
INSERT [dbo].[Status] ([ID], [Name]) VALUES (2, N'Завершен')
SET IDENTITY_INSERT [dbo].[Status] OFF
SET IDENTITY_INSERT [dbo].[Supplier] ON 

INSERT [dbo].[Supplier] ([ID], [Name]) VALUES (1, N'Велострана')
INSERT [dbo].[Supplier] ([ID], [Name]) VALUES (2, N'ЯндексМаркет')
INSERT [dbo].[Supplier] ([ID], [Name]) VALUES (3, N'Скилс')
INSERT [dbo].[Supplier] ([ID], [Name]) VALUES (4, N'ПерспективаГрупп')
INSERT [dbo].[Supplier] ([ID], [Name]) VALUES (5, N'kari')
SET IDENTITY_INSERT [dbo].[Supplier] OFF
SET IDENTITY_INSERT [dbo].[User] ON 

INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (1, 4, N'Администратор 1', N'admin1', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (2, 4, N'Администратор 2', N'admin2', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (3, 4, N'Администратор 3', N'admin3', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (4, 3, N'Менеджер 4', N'manager4', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (5, 3, N'Менеджер 5', N'manager5', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (6, 3, N'Менеджер 6', N'manager6', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (7, 2, N'Клиент 7', N'client7', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (8, 2, N'Клиент 8', N'client8', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (9, 2, N'Клиент 9', N'client9', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
INSERT [dbo].[User] ([ID], [RoleID], [Name], [Login], [Password]) VALUES (10, 2, N'Клиент 10', N'client10', N'f2401078e0b86c1944d8fefaa40ce726d160d9bdd1794bb3b6a4b9a01609419c')
SET IDENTITY_INSERT [dbo].[User] OFF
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
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    THROW;
END CATCH;
GO
